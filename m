From: "iko-soy" <iko-soy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross-compiling nixos for armv6l failing to build File-ShareDir
Date: Sat, 06 Feb 2021 17:26:43 +0000
Message-ID: <112173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112173
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I am trying to cross-compile nixos for the raspberry pi. Trying to do so leads to an error while trying to build `/nix/store/7x07kg9jvw7y1zxl2crk7lv4d73hmv0a-perl5.32.0-File-ShareDir-1.116-armv6l-unknown-linux-gnueabihf.drv`.

The error is this:

```
Can't load module IO, dynamic loading not available in this perl.
  (You may need to build a new perl executable which either supports
  dynamic loading or has the IO module statically linked into it.)
 at /nix/store/gjikgqfwbfgdavg5cm2nl2isgqj9xzwf-perl-5.32.0-armv6l-unknown-linux-gnueabihf/lib/perl5/5.32.0/armv6l-linux/IO/Handle.pm line 268.
Compilation failed in require at /nix/store/gjikgqfwbfgdavg5cm2nl2isgqj9xzwf-perl-5.32.0-armv6l-unknown-linux-gnueabihf/lib/perl5/5.32.0/armv6l-linux/IO/Handle.pm line 268.
BEGIN failed--compilation aborted at /nix/store/gjikgqfwbfgdavg5cm2nl2isgqj9xzwf-perl-5.32.0-armv6l-unknown-linux-gnueabihf/lib/perl5/5.32.0/armv6l-linux/IO/Handle.pm line 268.
Compilation failed in require at /nix/store/gjikgqfwbfgdavg5cm2nl2isgqj9xzwf-perl-5.32.0-armv6l-unknown-linux-gnueabihf/lib/perl5/5.32.0/armv6l-linux/IO/Seekable.pm line 100.
BEGIN failed--compilation aborted at /nix/store/gjikgqfwbfgdavg5cm2nl2isgqj9xzwf-perl-5.32.0-armv6l-unknown-linux-gnueabihf/lib/perl5/5.32.0/armv6l-linux/IO/Seekable.pm line 100.
Compilation failed in require at /nix/store/gjikgqfwbfgdavg5cm2nl2isgqj9xzwf-perl-5.32.0-armv6l-unknown-linux-gnueabihf/lib/perl5/5.32.0/armv6l-linux/IO/File.pm line 132.
BEGIN failed--compilation aborted at /nix/store/gjikgqfwbfgdavg5cm2nl2isgqj9xzwf-perl-5.32.0-armv6l-unknown-linux-gnueabihf/lib/perl5/5.32.0/armv6l-linux/IO/File.pm line 132.
Compilation failed in require at inc/latest/private.pm line 10.
BEGIN failed--compilation aborted at inc/latest/private.pm line 10.
Compilation failed in require at inc/latest.pm line 5.
Compilation failed in require at Makefile.PL line 18.
BEGIN failed--compilation aborted at Makefile.PL line 18.
```

I am using the nix expression from this repository: https://github.com/ilyakooo0/rasnixos.

**To Reproduce**
Steps to reproduce the behavior:
1. `git clone https://github.com/ilyakooo0/rasnixos.git`
2. `cd rasnixos`
3. `nix-build -j auto --argstr system x86_64-linux`

**Expected behavior**
Everything builds without error.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112173
