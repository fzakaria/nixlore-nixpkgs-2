From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.05] firefox: 88.0.1 -> 89.0
Date: Tue, 01 Jun 2021 00:05:40 +0000
Message-ID: <125139.c851723127@nixpkgs.nixlore.dev>
In-Reply-To: <125139@nixpkgs.nixlore.dev>
References: <125139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125139#issuecomment-851723127
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125139` at 5c0b4621 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- adoptopenjdk-icedtea-web <https://gist.github.com/dc2fdee6417bc11ea600643819328a90>
- xulrunner <https://gist.github.com/2cff0bd2ce6b6080716c30a21647d530> (firefox-unwrapped)
- slimerjs <https://gist.github.com/98929ae9dffa8deb5e2c76a0be4833ae>

  1 package built successfully:

- rust-cbindgen_latest

  2 suggestions:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`checkFlags` cannot contain spaces, please use `checkFlagsArray` in Bash.

Near pkgs/development/tools/rust/cbindgen/latest.nix:22:3:
```
   |
22 |   checkFlags = [
   |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/browsers/firefox/packages.nix:1:39:
```
  |
1 | { stdenv, lib, callPackage, fetchurl, fetchpatch, nixosTests }:
  |                                       ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125139` at 5c0b4621 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- adoptopenjdk-icedtea-web <https://gist.github.com/46b7fc5d0fa52464e2171470ee759d05>
- xulrunner <https://gist.github.com/cd461a97656e9479789e5592cee22468> (firefox-unwrapped)
- slimerjs <https://gist.github.com/c1639f378bd169215cc69b4a678d998a>

  1 package built successfully:

- rust-cbindgen_latest

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/browsers/firefox/packages.nix:1:39:
```
  |
1 | { stdenv, lib, callPackage, fetchurl, fetchpatch, nixosTests }:
  |                                       ^
```
- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`checkFlags` cannot contain spaces, please use `checkFlagsArray` in Bash.

Near pkgs/development/tools/rust/cbindgen/latest.nix:22:3:
```
   |
22 |   checkFlags = [
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
