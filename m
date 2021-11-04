From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Explicitly given `PKG_CONFIG_PATH` is overridden in `nix-shell -p pkg-config`
Date: Thu, 04 Nov 2021 21:12:18 +0000
Message-ID: <144657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144657
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works as expected:
```sh
$ NIX_PATH=nixpkgs=. nix-shell -p libjpeg --run 'PKG_CONFIG_PATH=/nix/store/bid5jacyr52nk2bpvbzkk6s32vl05kny-libpng-apng-1.6.37-dev/lib/pkgconfig pkg-config --list-all'
```
Output:
```
libpng   libpng - Loads and saves PNG files
libpng16 libpng - Loads and saves PNG files
```
As soon as we use `-p pkg-config`, it no longer works:
```sh
NIX_PATH=nixpkgs=. nix-shell -p pkg-config --run 'PKG_CONFIG_PATH=/nix/store/bid5jacyr52nk2bpvbzkk6s32vl05kny-libpng-apng-1.6.37-dev/lib/pkgconfig pkg-config --list-all'
```
No output.

I think this is bad, `pkg-config` should respect explicitly-given `PKG_CONFIG_PATH` variables. I suspect that the `pkg-config` shell hook destroys that accidentally.

## General repro

In your `nixpkgs` tree:
```sh
NIX_PATH=nixpkgs=. nix-shell -p libjpeg --run 'PKG_CONFIG_PATH=$(NIX_PATH=nixpkgs=. nix-build --no-out-link "<nixpkgs>" -A libpng.dev)/lib/pkgconfig pkg-config --list-all'

NIX_PATH=nixpkgs=. nix-shell -p pkg-config --run 'PKG_CONFIG_PATH=$(NIX_PATH=nixpkgs=. nix-build --no-out-link "<nixpkgs>" -A libpng.dev)/lib/pkgconfig pkg-config --list-all'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144657
