From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mocket: Resolve test failures
Date: Wed, 15 Feb 2023 19:22:57 +0000
Message-ID: <216511.c1431895234@nixpkgs.nixlore.dev>
In-Reply-To: <216511@nixpkgs.nixlore.dev>
References: <216511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216511#issuecomment-1431895234
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 216511` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.pytest-ansible
- python311Packages.pytest-ansible

  11 packages failed to build:

- python311Packages.ansible
- python311Packages.ansible-compat
- python311Packages.ansible-core
- python311Packages.ansible-kernel
- python311Packages.ansible-later
- python311Packages.ansible-lint
- python311Packages.ansible-runner
- python311Packages.geoip2
- python311Packages.parsedmarc
- python311Packages.sopel
- python311Packages.ttp

  16 packages built:

- ansible (ansible_2_14 ,python310Packages.ansible-core)
- ansible-later (python310Packages.ansible-later)
- ansible-lint (python310Packages.ansible-lint)
- ansible_2_12
- ansible_2_13
- kargo
- parsedmarc (python310Packages.parsedmarc)
- python310Packages.ansible
- python310Packages.ansible-compat
- python310Packages.ansible-kernel
- python310Packages.ansible-runner
- python310Packages.geoip2
- python310Packages.mocket
- python310Packages.sopel
- ttp (python310Packages.ttp)
- python311Packages.mocket

Edit:

`python311Packages.geoip2` fails with very similiar errors to the original mocket errors. And the relevant geoip2 tests use mocket.

  geoip2 test output (excerpt):
```
/nix/store/3jxwq9ln4iizm8b01bcnfzn98ivyrhwf-python3.11-aiohttp-3.8.3/lib/python3.11/site-packages/aiohttp/client.py:572: ClientOSError
=========================== short test summary info ============================
FAILED tests/webservice_test.py::TestAsyncClient::test_200_error - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
FAILED tests/webservice_test.py::TestAsyncClient::test_300_error - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
FAILED tests/webservice_test.py::TestAsyncClient::test_500_error - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
FAILED tests/webservice_test.py::TestAsyncClient::test_account_id_required - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
FAILED tests/webservice_test.py::TestAsyncClient::test_account_id_unkown - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
FAILED tests/webservice_test.py::TestAsyncClient::test_auth_invalid - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
FAILED tests/webservice_test.py::TestAsyncClient::test_bad_body_error - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
FAILED tests/webservice_test.py::TestAsyncClient::test_city_ok - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
FAILED tests/webservice_test.py::TestAsyncClient::test_country_ok - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
FAILED tests/webservice_test.py::TestAsyncClient::test_insights_ok - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
FAILED tests/webservice_test.py::TestAsyncClient::test_ip_address_not_found - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
FAILED tests/webservice_test.py::TestAsyncClient::test_ip_address_required - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
FAILED tests/webservice_test.py::TestAsyncClient::test_ip_address_reserved - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
FAILED tests/webservice_test.py::TestAsyncClient::test_license_key_required - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
FAILED tests/webservice_test.py::TestAsyncClient::test_me - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
FAILED tests/webservice_test.py::TestAsyncClient::test_no_body_error - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
FAILED tests/webservice_test.py::TestAsyncClient::test_out_of_queries_error - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
FAILED tests/webservice_test.py::TestAsyncClient::test_permission_required - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
FAILED tests/webservice_test.py::TestAsyncClient::test_request - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
FAILED tests/webservice_test.py::TestAsyncClient::test_unknown_error - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
FAILED tests/webservice_test.py::TestAsyncClient::test_user_id_required - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
FAILED tests/webservice_test.py::TestAsyncClient::test_user_id_unkown - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
FAILED tests/webservice_test.py::TestAsyncClient::test_weird_body_error - aiohttp.client_exceptions.ClientOSError: Cannot write to closing transport
======================== 23 failed, 128 passed in 1.88s ========================
```
