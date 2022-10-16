From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ffmpeg{,_{4,5}}-headless: init
Date: Sun, 16 Oct 2022 11:24:29 +0000
Message-ID: <196263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196263
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The FFmpeg closure is huge. It pulls in SDL, vdpau, and pulseaudio, which in turn pull in pipewire, dbus, etc., most of which are only useful for desktop systems.

This introduces `-minimal` variants of FFmpeg that are quite a bit smaller (not small enough imo), and updates Navidrome and unpaper to use them. There are probably more packages that could benefit from this.

For comparison:
```
$ nix path-info -Sh .#ffmpeg_4 .#ffmpeg_4-minimal .#ffmpeg_5 .#ffmpeg_5-minimal
/nix/store/0p929r2ifvymzd7jjny4gfmfa68k4g82-ffmpeg-4.4.2-bin     562.2M
/nix/store/a95pgdp816i9h230pa3yh750ar9vbdd3-ffmpeg-4.4.2-man       1.2M
/nix/store/ba3h2sa7m3kfa55w50dbdkb50wqia25f-ffmpeg-4.4.2-bin     163.6M
/nix/store/bspcw6q45bzyizvmkzd8g0zg5brhp0zj-ffmpeg-5.1.2-bin     562.6M
/nix/store/fax05c69zn6jg34n0qi5syghby0v4cwj-ffmpeg-5.1.2-man       1.3M
/nix/store/mxsqs9vk95q0cakrpj3c481wzkqacfmi-ffmpeg-4.4.2-man       1.2M
/nix/store/sjdp7cbnp6yf0hzflfalzcc47bph1xwn-ffmpeg-5.1.2-bin     164.0M
/nix/store/w0ra8kmiyn0l8xvfi5g1lb9a8vpdhppa-ffmpeg-5.1.2-man       1.3M
```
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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/196263
base-commit: 87d738e864333b40018706b700250d0bdff6f329
