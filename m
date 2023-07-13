From: "thelabcat" <thelabcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install Python3Full OpenAI module
Date: Thu, 13 Jul 2023 15:27:36 +0000
Message-ID: <243294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243294
X-GitHub-Login: thelabcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Attempting to install the python3 openai module package with configuration.nix results in the following error during system rebuild:
```
XFAIL test_client_functional.py::test_broken_connection[pyloop]
XFAIL test_connector.py::test_del_with_scheduled_cleanup[pyloop]
XFAIL test_web_functional.py::test_http10_keep_alive_default[pyloop]
XFAIL test_web_server.py::test_unsupported_upgrade[pyloop] - The behavior of C-extensions differs from pure-Python: https://github.com/aio-libs/aiohttp/issues/6446
XFAIL test_web_urldispatcher.py::test_decoded_url_match[pyloop-urldecoded_route] - Regression in v3.7: https://github.com/aio-libs/aiohttp/issues/5621
XFAIL test_web_urldispatcher.py::test_decoded_url_match[pyloop-urldecoded_route_with_regex] - Regression in v3.7: https://github.com/aio-libs/aiohttp/issues/5621
XFAIL test_web_urldispatcher.py::test_decoded_url_match[pyloop-urlencoded_route] - Regression in v3.7: https://github.com/aio-libs/aiohttp/issues/5621
ERROR test_web_sendfile_functional.py::test_static_file_if_match_custom_tags[sendfile-pyloop-etags0-200-] - pytest.PytestUnraisableExceptionWarning: Exception ignored in: <coroutine o...
= 2556 passed, 17 skipped, 6 deselected, 7 xfailed, 1 error in 207.95s (0:03:27) =
  [1272/1619] Linking target scipy/interpolate/_fitpack.cpython-310-x86_64-linux-gnu.so
  [1273/1619] Linking target scipy/signal/_spectral.cpython-310-x86_64-linux-gnu.so
  [1274/1619] Generating scipy/interpolate/dfitpack_module with a custom command
  [1275/1619] Compiling C object scipy/ndimage/_nd_image.cpython-310-x86_64-linux-gnu.so.p/src_ni_filters.c.o
/nix/store/91hwyc6c4r474zs56n9idbqj17dlcnna-stdenv-linux/setup: line 1604: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/7w9849cmpddrmndxj0g6mk8xga6l1dmk-python3.10-aiohttp-3.8.4.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/4z8xw716q4klx0dk6liffhbi70rf7r67-python3-3.10.12-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5rlyv02rg9kd72br7z0y36za9qgxr7d6-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i1mfsb3hwcnblg6f5b1k8qhq225swg23-nixos-system-wilbur-G5-5000-23.05.1935.98da3dd0de6.drv' failed to build
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Add this line to your package list in configuration.nix: `(pkgs.python3Full.withPackages(ps: with ps; [ pydub pygame pyautogui openai ]))`
2. Rebuild the system.

### Expected behavior
All python modules (including openai) install, and the build completes.

### Additional context
Installing the pip module produces a similar error.

### Notify maintainers

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.38, NixOS, 23.05 (Stoat), 23.05.1935.98da3dd0de6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243294
