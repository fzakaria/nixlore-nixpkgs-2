From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dropbox: No module named 'gi'
Date: Thu, 01 Jun 2023 08:30:19 +0000
Message-ID: <235345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235345
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Dropbox fails to install in new 23.05 install.

### Steps To Reproduce

```
$ dropbox start -i
Starting Dropbox...dropbox: locating interpreter
dropbox: logging to /tmp/dropbox-antifreeze-CAYLlO
dropbox: initializing
dropbox: initializing python 3.7.9
dropbox: setting program path '/home/brian/.dropbox-dist/dropbox-lnx.x86_64-111.3.447/dropbox'
dropbox: setting python path '/home/brian/.dropbox-dist/dropbox-lnx.x86_64-111.3.447:/home/brian/.dropbox-dist/dropbox-lnx.x86_64-111.3.447/python-packages.zip'
dropbox: python initialized
dropbox: running dropbox
dropbox: setting args
dropbox: enabling allocator metrics
dropbox: applying overrides
dropbox: running main script
dropbox: load fq extension '/home/brian/.dropbox-dist/dropbox-lnx.x86_64-111.3.447/cryptography.hazmat.bindings._constant_time.cpython-37m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/brian/.dropbox-dist/dropbox-lnx.x86_64-111.3.447/cryptography.hazmat.bindings._openssl.cpython-37m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/brian/.dropbox-dist/dropbox-lnx.x86_64-111.3.447/cryptography.hazmat.bindings._padding.cpython-37m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/brian/.dropbox-dist/dropbox-lnx.x86_64-111.3.447/psutil._psutil_linux.cpython-37m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/brian/.dropbox-dist/dropbox-lnx.x86_64-111.3.447/psutil._psutil_posix.cpython-37m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/brian/.dropbox-dist/dropbox-lnx.x86_64-111.3.447/apex._apex.cpython-37m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/brian/.dropbox-dist/dropbox-lnx.x86_64-111.3.447/tornado.speedups.cpython-37m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/brian/.dropbox-dist/dropbox-lnx.x86_64-111.3.447/wrapt._wrappers.cpython-37m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/brian/.dropbox-dist/dropbox-lnx.x86_64-111.3.447/PyQt5.QtWidgets.cpython-37m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/brian/.dropbox-dist/dropbox-lnx.x86_64-111.3.447/PyQt5.QtCore.cpython-37m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/brian/.dropbox-dist/dropbox-lnx.x86_64-111.3.447/PyQt5.QtGui.cpython-37m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/brian/.dropbox-dist/dropbox-lnx.x86_64-111.3.447/PyQt5.QtNetwork.cpython-37m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/brian/.dropbox-dist/dropbox-lnx.x86_64-111.3.447/PyQt5.QtDBus.cpython-37m-x86_64-linux-gnu.so'

Traceback (most recent call last):
  File "/home/brian/.nix-profile/bin/dropbox", line 1452, in start
    download()
  File "/home/brian/.nix-profile/bin/dropbox", line 294, in download
    import gi
ModuleNotFoundError: No module named 'gi'
```

### Expected behavior
It should start without errors.

### Screenshots
As above.

### Additional context

This is a new install of nixos 23.05, and dropbox installed using home-manager.

### Notify maintainers

@ttuegel 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.20230531.3a70dd9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235345
