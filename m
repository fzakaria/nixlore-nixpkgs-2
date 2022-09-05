From: "gp2112" <gp2112@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.telegraph: init at 2.1.0
Date: Mon, 05 Sep 2022 23:53:19 +0000
Message-ID: <189887.rc963156482@nixpkgs.nixlore.dev>
In-Reply-To: <189887.rc963087144@nixpkgs.nixlore.dev>
References: <189887@nixpkgs.nixlore.dev> <189887.rc963087144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189887#discussion_r963156482
X-GitHub-Login: gp2112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/telegraph/default.nix b/pkgs/development/python-modules/telegraph/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "2.1.0";
> +  disabled = pythonOlder "3.6";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "fqN7yHCNo/42aCfKv9k77Fi2+ggM1l3sf7X5coUiVpA=";
> +  };
> +
> +  doCheck = false;

So, all tests are passing when I execute _pytest_ in a python Virtual Environment, but when building with nix, it fails in 3 tests, all of "`test_get_page`", so I am ignoring them by now. Would you have any idea why this is happening?

**Output with nix build:**
```bash
error: builder for '/nix/store/9wmaif1lvcjsvqks702xyxjv9l124xdn-python3.10-telegraph-2.1.0.drv' failed with exit code 1;
       last 10 log lines:
       >
       > >           raise ConnectionError(e, request=request)
       > E           requests.exceptions.ConnectionError: HTTPSConnectionPool(host='api.telegra.ph', port=443): Max retries exceeded with url: /getPage/Hey-01-17-2 (Caused by NewConnectionError('<urllib3.connection.HTTPSConnection object at 0x7ffff5bbe4a0>: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution'))
       >
       > /nix/store/0lfjnldd0rvbr8w2pfd7bc7k4hc9jrjg-python3.10-requests-2.28.1/lib/python3.10/site-packages/requests/adapters.py:565: ConnectionError
       > =========================== short test summary info ============================
       > FAILED tests/test_telegraph.py::TestTelegraph::test_get_page - requests.excep...
       > FAILED tests/test_telegraph.py::TestTelegraph::test_get_page_html - requests....
       > FAILED tests/test_telegraph.py::TestTelegraph::test_get_page_without_content
       > =================== 3 failed, 12 passed, 1 skipped in 0.44s ====================
       For full logs, run 'nix log /nix/store/9wmaif1lvcjsvqks702xyxjv9l124xdn-python3.10-telegraph-2.1.0.drv'.
```
**Output in a python Venv:**
```bash
========================================= test session starts ==========================================
platform linux -- Python 3.10.6, pytest-7.1.3, pluggy-1.0.0
rootdir: /home/gui/test/telegraph
collected 16 items                                                                                     

tests/test_html_converter.py ............                                                        [ 75%]
tests/test_telegraph.py s...                                                                     [100%]

==================================== 15 passed, 1 skipped in 2.94s =====================================
```
thank you!
