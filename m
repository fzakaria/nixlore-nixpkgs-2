From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python3.9-watchdog-2.1.6` testing phase fails
Date: Tue, 23 Nov 2021 18:51:55 +0000
Message-ID: <147170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147170
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
tests/test_inotify_buffer.py::test_move_internal PASSED                  [ 36%]
tests/test_inotify_buffer.py::test_move_internal_batch PASSED            [ 37%]
tests/test_inotify_buffer.py::test_move_internal_batch ERROR             [ 37%]
tests/test_inotify_buffer.py::test_delete_watched_directory PASSED       [ 38%]
```
```
error: builder for '/nix/store/qc4pjqm6qwxwp7l00vaxc00abmppw4qs-python3.9-watchdog-2.1.6.drv' failed with exit code 1;
       last 10 log lines:
       > test_delete_self passed 1 out of the required 1 times. Success!
       > test_passing_unicode_should_give_unicode passed 1 out of the required 1 times. Success!
       > test_recursive_on passed 1 out of the required 1 times. Success!
       > test_recursive_off passed 1 out of the required 1 times. Success!
       > test_file_lifecyle passed 1 out of the required 1 times. Success!
       >
       > ===End Flaky Test Report===
       > =========================== short test summary info ============================
       > ERROR tests/test_inotify_buffer.py::test_move_internal_batch - AssertionError...
       > =================== 107 passed, 5 skipped, 1 error in 53.76s ===================
```

### Steps To Reproduce
unknown/untested, probably when building the `python39.pkgs.watchdog` package.

### Expected behavior
The test should either PASS or get filtered

### Additional context
Add any other context about the problem here.

### Notify maintainers
@fabaff @austinbutler

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.76, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211108_7a71621`
 - nixpkgs: `/etc/nix-flake-channels/nixpkgs`
```
(build against nixpkgs 2b7d568a8faca9c51ec97f8a0dff3f36efd62704)

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - python39.pkgs.watchdog
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147170
