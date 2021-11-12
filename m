From: "jakobneufeld" <jakobneufeld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python astroid fails to build.
Date: Fri, 12 Nov 2021 18:54:02 +0000
Message-ID: <145669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145669
X-GitHub-Login: jakobneufeld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
The bug is that I get this error when I run `nix-env -i poetry`.
```


tests/unittest_brain.py:1224: AssertionError
=========================== short test summary info ============================
FAILED tests/unittest_brain.py::TypingBrain::test_typing_alias_type - Asserti...
====== 1 failed, 912 passed, 36 skipped, 14 xfailed, 1 xpassed in 13.83s =======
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
       > ====== 1 failed, 912 passed, 36 skipped, 14 xfailed, 1 xpassed in 13.83s =======
```
I get the error while it is testing python astroid builds. It says testing python astroid then it fails.

### Steps To Reproduce
Steps to reproduce the behavior:
1.  run nix-env -i poetry
2. ...
3. ...

### Expected behavior
A clear and concise description of what you expected to happen.
I expected the package to be installed normally.

### Screenshots
If applicable, add screenshots to help explain your problem.
Here is a screenshot of my term!

![2021-11-12_19-53](https://user-images.githubusercontent.com/24791219/141519986-c1dbf2c9-d87e-4da1-9398-62b5dc960d2c.png)
### Additional context
Add any other context about the problem here.

I am new to NixOS so please, shout at me if I am stupid!

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.75, NixOS, 21.05.3916.3b1789322fc (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - channels(drzoidberg): `"home-manager-21.05, nixgl, nixos-unstable-21.11pre328987.c935f5e0add"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/145669
