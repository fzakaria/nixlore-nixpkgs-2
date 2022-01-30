From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python3.pkgs.sentry-sdk` failed to built because of testing failure
Date: Sun, 30 Jan 2022 05:57:25 +0000
Message-ID: <157359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157359
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Unable to install/build python3.pkgs.sentry-sdk because one of its test failure
```
FAILED tests/integrations/requests/test_requests.py::test_crumb_capture - req...
       > = 1 failed, 593 passed, 31 skipped, 17 deselected, 1 xfailed, 1 xpassed, 45 warnings in 68.33s (0:01:08) =
```
### Steps To Reproduce
```console
nix-shell -p python3.pkgs.sentry-sdk
```
Then this command directly failed after a while.

### Expected behavior
A clear and concise description of what you expected to happen.

Above command should be successfully run.

### Screenshots
If applicable, add screenshots to help explain your problem.
```console
tests/integrations/redis/test_redis.py .                                 [ 65%]
tests/integrations/requests/test_requests.py F                           [ 65%]
...
...
...
FAILED tests/integrations/requests/test_requests.py::test_crumb_capture - req...
= 1 failed, 593 passed, 31 skipped, 17 deselected, 1 xfailed, 1 xpassed, 45 warnings in 71.91s (0:01:11) =
error: builder for '/nix/store/dvr2vlk2cx5qdqacpvp82z475vjv5akc-python3.9-sentry-sdk-1.5.2.drv' failed with exit code 1;
       last 10 log lines:
       >     pyramid_config.set_authentication_policy(AuthenticationPolicy())
       >
       > tests/integrations/trytond/test_trytond.py::test_rpc_error_page
       >   /build/source/tests/integrations/trytond/test_trytond.py:127: DeprecationWarning: The test client no longer returns a tuple, it returns a 'TestResponse'. Tuple unpacking is deprecated and will be removed in Werkzeug 2.1. Access the attributes 'data', 'status', and 'headers' instead.
       >     (content, status, headers) = response
       >
       > -- Docs: https://docs.pytest.org/en/stable/warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/integrations/requests/test_requests.py::test_crumb_capture - req...
       > = 1 failed, 593 passed, 31 skipped, 17 deselected, 1 xfailed, 1 xpassed, 45 warnings in 71.91s (0:01:11) =

```
(full output attached in
[log.md](https://github.com/NixOS/nixpkgs/files/7965372/log.md)
)
### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.94, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-22.05pre349657.5bb20f9dc70"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157359
