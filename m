From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Runtime conflict for libpng in ROOT 6.22.08
Date: Mon, 17 May 2021 20:32:55 +0000
Message-ID: <123408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123408
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm trying to use latest unstable branch in a flake that contains ROOT 6.22.08. The `root` package contains a program `rootbrowse`. When I try to launch that, I got the following segmentation fault, hinting on build time and runtime conflict for `libpng`:
```libpng warning: Application built with libpng-1.2.23 but running with 1.6.37
TASImage::GetMask:0: RuntimeWarning: No image
libpng warning: Application built with libpng-1.2.23 but running with 1.6.37
TASImage::GetMask:0: RuntimeWarning: No image
Error in <TGVScrollBar::TGVScrollBar>: arrow_*.xpm not found
 *** Break *** segmentation violation
 Generating stack trace...
<omitted here, see attached log>
```
**To Reproduce**
Steps to reproduce the behavior:
1. Use `flake.nix` from [this repo](https://github.com/umd-lhcb/root-curated)
2. `nix develop --no-update-lock-file`
3. `rootbrowse`

**Expected behavior**
The program should run w/o problem

**Additional context**
[root_6_22_08_segfault_libpng.txt](https://github.com/NixOS/nixpkgs/files/6496738/root_6_22_08_segfault_libpng.txt)

The command line `root` runs OK, provided that no graphical interface is invoked. Same segmentation fault would occur if in a `ROOT` shell, I do the following:
```
TBrowser a
```
**Notify maintainers**

@veprbl

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Not sure if this is useful, as I tried to install `nix-info` as part of my flake yet I still get this:

 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.12, NixOS, 20.09.2205.65c9cc79f1d (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - channels(root): `"nixos-20.09.3925.63adedf6319"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123408
