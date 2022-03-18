From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httplib2: disable darwin incompatible test
Date: Fri, 18 Mar 2022 19:03:43 +0000
Message-ID: <164731.c1072714122@nixpkgs.nixlore.dev>
In-Reply-To: <164731@nixpkgs.nixlore.dev>
References: <164731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164731#issuecomment-1072714122
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer, here's the output on my machine:
```console
❯ nix build .#python3Packages.azure-core
error: builder for '/nix/store/chdvdv8l8pli3fhmvc81k1qjq0vzfxm7-python3.9-azure-core-1.21.1.drv' failed with exit code 1;
       last 10 log lines:
       > Unclosed client session
       > client_session: <aiohttp.client.ClientSession object at 0x103de7640>
       > Unclosed connector
       > connections: ['[(<aiohttp.client_proto.ResponseHandler object at 0x103dafa60>, 10.94721475)]']
       > connector: <aiohttp.connector.TCPConnector object at 0x103de74f0>
       > Unclosed client session
       > client_session: <aiohttp.client.ClientSession object at 0x103b5e220>
       > Unclosed connector
       > connections: ['[(<aiohttp.client_proto.ResponseHandler object at 0x103eed7c0>, 10.961111833)]']
       > connector: <aiohttp.connector.TCPConnector object at 0x103b5e940>
       For full logs, run 'nix log /nix/store/chdvdv8l8pli3fhmvc81k1qjq0vzfxm7-python3.9-azure-core-1.21.1.drv'.

❯ uname -a
Darwin MaloBookPro 21.4.0 Darwin Kernel Version 21.4.0: Mon Feb 21 20:35:58 PST 2022; root:xnu-8020.101.4~2/RELEASE_ARM64_T6000 arm64 arm Darwin
```
Where those 8 tests are still the culprit for me:
```
=========================== short test summary info ============================
FAILED tests/test_rest_polling.py::test_put_operation_location_polling_fail
FAILED tests/test_rest_polling.py::test_put_location_polling_fail - azure.cor...
FAILED tests/test_rest_polling.py::test_patch_operation_location_polling_fail
FAILED tests/test_rest_polling.py::test_patch_location_polling_fail - azure.c...
FAILED tests/async_tests/test_rest_polling_async.py::test_put_operation_location_polling_fail
FAILED tests/async_tests/test_rest_polling_async.py::test_put_location_polling_fail
FAILED tests/async_tests/test_rest_polling_async.py::test_patch_operation_location_polling_fail
FAILED tests/async_tests/test_rest_polling_async.py::test_patch_location_polling_fail
========== 8 failed, 223 passed, 838 deselected, 9 warnings in 10.67s ==========
Unclosed client session
client_session: <aiohttp.client.ClientSession object at 0x103e0c2e0>
Unclosed connector
connections: ['[(<aiohttp.client_proto.ResponseHandler object at 0x103dcc4c0>, 10.898959458)]']
connector: <aiohttp.connector.TCPConnector object at 0x103e0c580>
Unclosed client session
client_session: <aiohttp.client.ClientSession object at 0x103de7640>
Unclosed connector
connections: ['[(<aiohttp.client_proto.ResponseHandler object at 0x103dafa60>, 10.94721475)]']
connector: <aiohttp.connector.TCPConnector object at 0x103de74f0>
Unclosed client session
client_session: <aiohttp.client.ClientSession object at 0x103b5e220>
Unclosed connector
connections: ['[(<aiohttp.client_proto.ResponseHandler object at 0x103eed7c0>, 10.961111833)]']
connector: <aiohttp.connector.TCPConnector object at 0x103b5e940>
```
