From: "djmaze" <djmaze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yubioath-desktop 5.0.4: error finding yubikey
Date: Wed, 25 Nov 2020 21:52:14 +0000
Message-ID: <104940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104940
X-GitHub-Login: djmaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since my last 20.09 update, yubioath-desktop does not recognize my yubikey (plugged via USB) anymore but shows error messages in the terminal.

Start of the output:
```
Got library name:  "/nix/store/pd3xvxv3b9j6q704hp7h0lyr6i8wr8y4-pyotherside-1.5.9/lib/qt-5.15.0/qml/io/thp/pyotherside/libpyothersideplugin.so"
Qt Quick Layouts: Detected recursive rearrange. Aborting after two iterations.
Qt Quick Layouts: Detected recursive rearrange. Aborting after two iterations.
Qt Quick Layouts: Detected recursive rearrange. Aborting after two iterations.
"PyOtherSide error: Traceback (most recent call last):\n\n  File \"qrc:///py/yubikey.py\", line 12, in <module>\n    from ykman.descriptor import (\n\n  File \"/ni
x/store/d4wk69sgrv84bi1gfvar8ndpwm41dpmq-python3.8-yubikey-manager-3.1.1/lib/python3.8/site-packages/ykman/descriptor.py\", line 30, in <module>\n    from .util im
port PID, TRANSPORT, Mode, YUBIKEY\n\n  File \"/nix/store/d4wk69sgrv84bi1gfvar8ndpwm41dpmq-python3.8-yubikey-manager-3.1.1/lib/python3.8/site-packages/ykman/util.p
y\", line 41, in <module>\n    from OpenSSL import crypto\n\n  File \"/nix/store/kl2vfvl9abyh9i1vav7pl7jjqb33952y-python3.8-pyOpenSSL-19.1.0/lib/python3.8/site-pac
kages/OpenSSL/__init__.py\", line 8, in <module>\n    from OpenSSL import crypto, SSL\n\n  File \"/nix/store/kl2vfvl9abyh9i1vav7pl7jjqb33952y-python3.8-pyOpenSSL-1
9.1.0/lib/python3.8/site-packages/OpenSSL/crypto.py\", line 15, in <module>\n    from OpenSSL._util import (\n\n  File \"/nix/store/kl2vfvl9abyh9i1vav7pl7jjqb33952
y-python3.8-pyOpenSSL-19.1.0/lib/python3.8/site-packages/OpenSSL/_util.py\", line 6, in <module>\n    from cryptography.hazmat.bindings.openssl.binding import Bind
ing\n\n  File \"/nix/store/mgwlnh7mgx7fidav3xw0md8zj6b7rbzn-python3.8-cryptography-3.2.1/lib/python3.8/site-packages/cryptography/hazmat/bindings/openssl/binding.p
y\", line 220, in <module>\n    Binding.init_static_locks()\n\n  File \"/nix/store/mgwlnh7mgx7fidav3xw0md8zj6b7rbzn-python3.8-cryptography-3.2.1/lib/python3.8/site
-packages/cryptography/hazmat/bindings/openssl/binding.py\", line 155, in init_static_locks\n    __import__(\"_ssl\")\n\nModuleNotFoundError: No module named '_ssl
'\n"
Unhandled PyOtherSide error: Cannot import module: yubikey (Traceback (most recent call last):

  File "qrc:///py/yubikey.py", line 12, in <module>
    from ykman.descriptor import (

  File "/nix/store/d4wk69sgrv84bi1gfvar8ndpwm41dpmq-python3.8-yubikey-manager-3.1.1/lib/python3.8/site-packages/ykman/descriptor.py", line 30, in <module>
    from .util import PID, TRANSPORT, Mode, YUBIKEY

  File "/nix/store/d4wk69sgrv84bi1gfvar8ndpwm41dpmq-python3.8-yubikey-manager-3.1.1/lib/python3.8/site-packages/ykman/util.py", line 41, in <module>
    from OpenSSL import crypto

  File "/nix/store/kl2vfvl9abyh9i1vav7pl7jjqb33952y-python3.8-pyOpenSSL-19.1.0/lib/python3.8/site-packages/OpenSSL/__init__.py", line 8, in <module>
    from OpenSSL import crypto, SSL

  File "/nix/store/kl2vfvl9abyh9i1vav7pl7jjqb33952y-python3.8-pyOpenSSL-19.1.0/lib/python3.8/site-packages/OpenSSL/crypto.py", line 15, in <module>
    from OpenSSL._util import (

  File "/nix/store/kl2vfvl9abyh9i1vav7pl7jjqb33952y-python3.8-pyOpenSSL-19.1.0/lib/python3.8/site-packages/OpenSSL/_util.py", line 6, in <module>
    from cryptography.hazmat.bindings.openssl.binding import Binding

  File "/nix/store/mgwlnh7mgx7fidav3xw0md8zj6b7rbzn-python3.8-cryptography-3.2.1/lib/python3.8/site-packages/cryptography/hazmat/bindings/openssl/binding.py", line
 220, in <module>
    Binding.init_static_locks()

  File "/nix/store/mgwlnh7mgx7fidav3xw0md8zj6b7rbzn-python3.8-cryptography-3.2.1/lib/python3.8/site-packages/cryptography/hazmat/bindings/openssl/binding.py", line
 155, in init_static_locks
    __import__("_ssl")

ModuleNotFoundError: No module named '_ssl'
)
"PyOtherSide error: Traceback (most recent call last):\n\n  File \"<string>\", line 1, in <module>\n\nNameError: name 'yubikey' is not defined\n"
Unhandled PyOtherSide error: Function not found: 'yubikey.init' (Traceback (most recent call last):

  File "<string>", line 1, in <module>

NameError: name 'yubikey' is not defined
)
"PyOtherSide error: Traceback (most recent call last):\n\n  File \"<string>\", line 1, in <module>\n\nNameError: name 'yubikey' is not defined\n"
Unhandled PyOtherSide error: Function not found: 'yubikey.controller.check_descriptors' (Traceback (most recent call last):

  File "<string>", line 1, in <module>
```
**To Reproduce**
Steps to reproduce the behavior:
1. install yubioath-desktop from 20.09 stable (5.04, same problem with unstable as well)
2. run `yubioath-desktop` in a terminal

**Expected behavior**

The command should not show any error output in the terminal and list my OATH keys in the GUI instead.

**Additional context**

I can successfully get information about the key using `ykman info`, so the yubikey itself seems to be working correctly. EDIT: `ykman oath list` works as well.

**Notify maintainers**
@mic92 @rissson

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.78, NixOS, 20.09.2016.19db3e5ea27 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2016.19db3e5ea27"`
 - channels(martin): `"home-manager-20.09, nixos-20.09.2016.19db3e5ea27, nixpkgs-unstable-21.03pre253014.6625284c397"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/104940
