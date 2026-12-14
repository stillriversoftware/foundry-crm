ENV["RAILS_ENV"] ||= "test"
# ApplicationMailer reads NOTIFICATION_EMAIL at load time. CI sets it; default it
# here (before the app boots) so the suite also runs outside CI and the devcontainer.
ENV["NOTIFICATION_EMAIL"] ||= "test@example.com"
require_relative "../config/environment"
require "rails/test_help"

module ActiveSupport
  class TestCase
    # Run tests in parallel with specified workers
    parallelize(workers: :number_of_processors)

    # Setup all fixtures in test/fixtures/*.yml for all tests in alphabetical order.
    fixtures :all

    # Add more helper methods to be used by all tests here...
  end
end
