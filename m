From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.httpie: re-enable tests
Date: Mon, 16 Jan 2023 08:38:48 +0000
Message-ID: <210996.c1383670401@nixpkgs.nixlore.dev>
In-Reply-To: <210996@nixpkgs.nixlore.dev>
References: <210996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210996#issuecomment-1383670401
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 210996` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python311Packages.httpie
- python311Packages.httpie-ntlm

  3 packages built:

- http-prompt
- httpie (python310Packages.httpie)
- python310Packages.httpie-ntlm

Perhaps only related to Python 3.11:
```
[...]
       last 10 log lines:
       > FAILED tests/test_cli.py::test_url_colon_slash_slash_only - AssertionError: assert 'http: LogLev...host supplied' == 'http: error:...ho...
       > FAILED tests/test_output.py::TestQuietFlag::test_quiet_with_check_status_non_zero - AssertionError: assert 'http: warning: HTTP 500' in '\nhttp: LogLevel.WARNI...
       > FAILED tests/test_output.py::TestQuietFlag::test_quiet_with_check_status_non_zero_pipe - AssertionError: assert 'http: warning: HTTP 500' in '\nhttp: LogLevel.WARNI...
       > FAILED tests/test_output.py::TestQuietFlag::test_quiet_quiet_with_check_status_non_zero_pipe - AssertionError: assert 'http: warning: HTTP 500' in '\nhttp: LogLevel.WARNI...
       > FAILED tests/test_plugins_cli.py::test_plugins_upgrade - AssertionError: assert '1.0.0' == '2.0.0'
       > FAILED tests/test_sessions.py::TestCookieStorage::test_existing_and_new_cookies_sent_in_request[new=bar;chocolate=milk-new_cookies_dict1-chocolate=milk; cookie1=foo; cookie2=foo; new=bar] - AssertionError: assert 'Cookie: chocolate=milk; cookie1=foo; cookie2=foo; n...
       > FAILED tests/test_sessions.py::TestCookieStorage::test_existing_and_new_cookies_sent_in_request[new=bar; chocolate=milk-new_cookies_dict2-chocolate=milk; cookie1=foo; cookie2=foo; new=bar] - AssertionError: assert 'Cookie: chocolate=milk; cookie1=foo; cookie2=foo; n...
       > FAILED tests/test_sessions.py::TestCookieStorage::test_existing_and_new_cookies_sent_in_request[new=bar; chocolate=milk;;;-new_cookies_dict4-chocolate=milk; cookie1=foo; cookie2=foo; new=bar] - AssertionError: assert 'Cookie: chocolate=milk; cookie1=foo; cookie2=foo; n...
       > = 8 failed, 986 passed, 25 skipped, 3 deselected, 2 xfailed, 2 xpassed, 345 warnings in 81.55s (0:01:21) =
       > /nix/store/chilfhdcsnmwjl7igrw26j1lrc0zar35-stdenv-linux/setup: line 1570: pop_var_context: head of shell_variables not a function context
```
