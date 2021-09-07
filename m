From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python pylint depandancy astroid-2.5.1.drv failed with exit code 1
Date: Tue, 07 Sep 2021 16:28:10 +0000
Message-ID: <137001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137001
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
Package declared python39Packages.pylint failed to build due to dependency error build "astroid-2.5.1.drv failed with exit code 1"

### Steps To Reproduce
Steps to reproduce the behavior:
1. in configuration.nix declare to install python39Packages.pylint

Error
```
error: builder for '/nix/store/84qlmiwsgz0dlz96jy8228xs3kyd0c4q-python3.9-astroid-2.5.1.drv' failed with exit code 1;
       last 10 log lines:
       >         assert isinstance(meta, nodes.ClassDef)
       > >       assert meta.name == "ABCMeta_typing"
       > E       AssertionError: assert 'Meta' == 'ABCMeta_typing'
       > E         - ABCMeta_typing
       > E         + Meta
       >
       > tests/unittest_brain.py:1224: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/unittest_brain.py::TypingBrain::test_typing_alias_type - Asserti...
       > ====== 1 failed, 912 passed, 36 skipped, 14 xfailed, 1 xpassed in 10.16s =======
       For full logs, run 'nix log /nix/store/84qlmiwsgz0dlz96jy8228xs3kyd0c4q-python3.9-astroid-2.5.1.drv'.
error: 1 dependencies of derivation '/nix/store/068a404lya7056ib914n3bakzmd76n5j-python3-3.9.6-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v4z6gnwk1kaaws2nyyk0yfrbfyaqy6wb-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mafzchjblpnnsr7isca5vrj02pijlygi-python3-3.9.6-env-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b63aal4si7k9sfrkwqdmhrhngcpms6a2-home-manager-generation.drv' failed to build
```
### Expected behavior
A clear and concise description of what you expected to happen.
pylint to be installed

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.1, NixOS, 21.05.20210906.fd6dba4 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(mudrii): `"home-manager-21.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137001
