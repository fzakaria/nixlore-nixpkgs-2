From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yubioath-desktop: No module 'ykman.descriptor'
Date: Thu, 15 Apr 2021 17:46:35 +0000
Message-ID: <119552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119552
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On current nixos-unstable, yubioath-desktop starts up, but does not detect a connected yubikey and spews error messages to the terminal.

I believe this is related to https://github.com/Yubico/yubioath-desktop/issues/693 and might be fixable by updating the package.

**To Reproduce**
Steps to reproduce the behavior:
1. Connect a yubikey (4 nano); set `services.pcscd.enable = true;` and rebuild (optional, I believe)
1. `nix-shell -p yubioath-desktop`
2. `$ yubioath-desktop`

**Expected behavior**

Would expect the key to be discovered and silence on the terminal.

**Screenshots**
```
$ yubioath-desktop
Got library name:  "/nix/store/00avfy0caylrsxil0ss1zc7gm89s31gd-pyotherside-1.5.9/lib/qt-5.15.2/qml/io/thp/pyotherside/libpyothersideplugin.so"
"PyOtherSide error: Traceback (most recent call last):\n\n  File \"qrc:///py/yubikey
.py\", line 12, in <module>\n    from ykman.descriptor import (\n\nModuleNotFoundError: No module named 'ykman.descriptor'\n"
Unhandled PyOtherSide error: Cannot import module: yubikey (Traceback (most recent call last):

  File "qrc:///py/yubikey.py", line 12, in <module>
    from ykman.descriptor import (

ModuleNotFoundError: No module named 'ykman.descriptor'
)
"PyOtherSide error: Traceback (most recent call last):\n\n  File \"<string>\", line 1, in <module>\n\nNameError:
name 'yubikey' is not defined\n"
Unhandled PyOtherSide error: Function not found: 'yubikey.init' (Traceback (most recent call last):

  File "<string>", line 1, in <module>

NameError: name 'yubikey' is not defined
)
"PyOtherSide error: Traceback (most recent call last):\n\n  File \"<string>\", line 1, in <module>\n\nNameError:
name 'yubikey' is not defined\n"
Unhandled PyOtherSide error: Function not found: 'yubikey.controller.check_descriptors' (Traceback (most recent call last):

  File "<string>", line 1, in <module>

NameError: name 'yubikey' is not defined
)
```
**Additional context**
(none)

**Notify maintainers**
@Mic92 @rissson

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.27, NixOS, 21.05.20210409.842f900 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - nixpkgs: `/nix/store/d7bsnyyw1wbmkv197krfd0fbaw1rqcpv-source

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: yubioath-desktop
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119552
