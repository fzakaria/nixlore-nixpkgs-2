From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zig: builds for -march=native by default
Date: Thu, 08 Sep 2022 10:55:21 +0000
Message-ID: <185665.c1240555770@nixpkgs.nixlore.dev>
In-Reply-To: <185665@nixpkgs.nixlore.dev>
References: <185665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185665#issuecomment-1240555770
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

grepping for `zig build` in nixpkgs currently gives us this:
```
pkgs/applications/misc/mepo/default.nix:    zig build test
pkgs/applications/misc/mepo/default.nix:    zig build -Drelease-safe=true -Dcpu=baseline --prefix $out install
pkgs/applications/misc/rivercarro/default.nix:    zig build -Drelease-safe -Dcpu=baseline --prefix $out install
pkgs/applications/window-managers/river/default.nix:    zig build -Drelease-safe -Dcpu=baseline ${lib.optionalString xwaylandSupport "-Dxwayland"} -Dman-pages --prefix $out install
pkgs/development/tools/zls/default.nix:    zig build -Drelease-safe -Dcpu=baseline --prefix $out install
pkgs/games/blackshades/default.nix:    zig build -Drelease-fast -Dcpu=baseline --prefix $out install
pkgs/tools/misc/clipbuzz/default.nix:    zig build -Drelease-safe -Dcpu=baseline --prefix $out install
pkgs/tools/misc/findup/default.nix:    zig build -Drelease-safe -Dcpu=baseline --prefix $out
```
all of those look like they're doing the right thing, but
1. that doesn't cover software like `ncdu`, which uses a makefile, which didn't/doesn't have these flags
2. it's manually specified for every package

To fix both these shortcomings, we should probably create a zig setupHook, so including `zig` in your `nativeBuildInputs` calls `zig build` automatically and a wrapper, so the flags are always correct, even if a makefile is used which calls zig without the appropriate flags.

The real-world issue this would fix is #185644 and it would ideally prevent any such issues from occurring again in the future.
