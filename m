From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autokey: completely broken
Date: Thu, 08 Apr 2021 18:55:51 +0000
Message-ID: <118840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118840
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The package "autokey" is completely broken. All commands (autokey-gtk, autokey-qt, autokey-shell) fail.
So, it's completely unusable.

**To Reproduce**
```
$ autokey-gtk
X protocol error:
<class 'Xlib.error.BadAccess'>: code = 10, resource_id = 309, sequence_number = 19, major_opcode = 33, minor_opcode = 0
X protocol error:
<class 'Xlib.error.BadAccess'>: code = 10, resource_id = 309, sequence_number = 20, major_opcode = 33, minor_opcode = 0
X protocol error:
<class 'Xlib.error.BadAccess'>: code = 10, resource_id = 309, sequence_number = 21, major_opcode = 33, minor_opcode = 0
X protocol error:
<class 'Xlib.error.BadAccess'>: code = 10, resource_id = 309, sequence_number = 22, major_opcode = 33, minor_opcode = 0

^C

$ autokey-qt
Traceback (most recent call last):
  File "/nix/store/4nij86a5hk9z4j6l9fkcnfincpmws1c0-autokey-0.94.1/bin/..autokey-qt-wrapped-wrapped", line 57, in <module>
    from autokey.qtapp import Application
  File "/nix/store/4nij86a5hk9z4j6l9fkcnfincpmws1c0-autokey-0.94.1/lib/python3.8/site-packages/autokey/qtapp.py", line 33, in <module>
    import dbus.mainloop.qt
ModuleNotFoundError: No module named 'dbus.mainloop.qt'

$ autokey-shell
Traceback (most recent call last):
  File "<string>", line 2, in <module>
ModuleNotFoundError: No module named 'autokey'
>>> 
```
**Notify maintainers**
@pneumaticat

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.105, NixOS, 20.09`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118840
