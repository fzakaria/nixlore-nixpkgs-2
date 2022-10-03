From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openapi-core: 0.14.2 -> 0.15.0
Date: Mon, 03 Oct 2022 15:18:57 +0000
Message-ID: <194236.c1265628999@nixpkgs.nixlore.dev>
In-Reply-To: <194236@nixpkgs.nixlore.dev>
References: <194236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194236#issuecomment-1265628999
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 194236` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages failed to build:

- manim
- python310Packages.jupyterlab
- python310Packages.jupyterlab-git
- python310Packages.jupyterlab-lsp
- python310Packages.jupyterlab_server
- python310Packages.jupytext
- python39Packages.jupyterlab
- python39Packages.jupyterlab-git
- python39Packages.jupyterlab-lsp
- python39Packages.jupyterlab_server
- python39Packages.jupytext

  2 packages built:

- python310Packages.openapi-core
- python39Packages.openapi-core

---

`jupyterlab_server` fails to build because of 5 failing tests in `tests/nbconvert/test_handlers.py`. These fails share the same error "tornado.httpclient.HTTPClientError: HTTP 500: Internal Server Error".

Edit: It's `jupyter_server` (not `jupterlab_server`):
```
error: builder for '/nix/store/mhwav82k7wbh5qrbp696k6zw7l9ljgvy-python3.10-jupyter_server-1.19.1.drv' failed with exit code 1;
       last 10 log lines:
       > 1.24s call     tests/auth/test_authorizer.py::test_authorized_requests[True-GET-/api/kernels-None]
       > 1.22s call     tests/auth/test_authorizer.py::test_authorized_requests[False-POST-/api/kernels/{kernel_id}/restart-None]
       > =========================== short test summary info ============================
       > SKIPPED [5] tests/conftest.py:36: Skipping this test because it's marked 'integration_test'. Run integration tests using the `--integration_tests` flag.
       > FAILED tests/nbconvert/test_handlers.py::test_from_file - tornado.httpclient....
       > FAILED tests/nbconvert/test_handlers.py::test_from_file_download - tornado.ht...
       > FAILED tests/nbconvert/test_handlers.py::test_from_file_zip - tornado.httpcli...
       > FAILED tests/nbconvert/test_handlers.py::test_from_post - tornado.httpclient....
       > FAILED tests/nbconvert/test_handlers.py::test_from_post_zip - tornado.httpcli...
       > = 5 failed, 628 passed, 5 skipped, 2 deselected, 3176 warnings in 96.12s (0:01:36) =
       For full logs, run 'nix log /nix/store/mhwav82k7wbh5qrbp696k6zw7l9ljgvy-python3.10-jupyter_server-1.19.1.drv'.
```
