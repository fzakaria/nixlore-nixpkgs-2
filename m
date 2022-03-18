From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/nixos-enter: fix resolv.conf error handling and cleanup
Date: Fri, 18 Mar 2022 16:33:52 +0000
Message-ID: <164735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164735
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

I was trying to update a NixOS install on an SD card using `nixos-install`, when I ran into the following error (with `set -x` enabled):
```
+ chroot_add_resolv_conf /mnt/sd
+ local chrootdir=/mnt/sd resolv_conf=/mnt/sd/etc/resolv.conf
+ [[ -e /etc/resolv.conf ]]
+ [[ -L /mnt/sd/etc/resolv.conf ]]
++ readlink /mnt/sd/etc/resolv.conf
+ resolv_conf=/etc/static/resolv.conf
+ [[ /etc/static/resolv.conf = /* ]]
+ resolv_conf=/mnt/sd/etc/static/resolv.conf
+ [[ ! -f /mnt/sd/etc/static/resolv.conf ]]
+ install -Dm644 /dev/null /mnt/sd/etc/static/resolv.conf
install: cannot create directory '/mnt/sd/etc/static': File exists
+ return 1
+ print 'ERROR: failed to set up resolv.conf'
/nix/store/cm8dxjnd6nzrnxijwhb2jwng2v7jsi2h-nixos-enter/bin/nixos-enter: line 91: print: command not found
```
The main issue here is that the error message uses a non-existent `print` function. I changed this to use `echo` and made the error format match the other error message in the script.

I initially thought the `install: cannot create directory '/mnt/sd/etc/static': File exists` error was caused by a bug in the script, but it appears to have been the result of filesystem corruption. After updating the system, I never saw that error again.

While I was at it, I decided to clean up the script a bit. I switched the variable names to camel case to match the rest of the file, and quoted all path variables.

One thing to note is that nested symlinks are pretty common. Any config that uses systemd-resolved will have them: `/etc/resolv.conf` -> `/etc/static/resolv.conf` -> `/run/systemd/resolve/stub-resolv.conf`. The script works fine with this scenario; it just bind mounts over `/etc/static/resolv.conf`.

cc @Artturin

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164735
base-commit: dccd0f76c3dd092d66fd9d5388fd76d1f7edbc66
