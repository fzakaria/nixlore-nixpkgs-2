From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] binutils: apply debian's patch if isMips64n64
Date: Wed, 06 Apr 2022 07:05:16 +0000
Message-ID: <167489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167489
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Upstream binutils is missing sensible defaults for a few flags (notably linker personality) when cross-compiling to `mips64el-*-*abi64`.

Most of the time this isn't an issue because packages that invoke the linker directly detect the flags from gcc's behavior (for example, libtool does this) and gcc has good code for detecting the right defaults.  However some do not; notably nix, itself lacks this.

Presumably Debian is working on upstreaming this, and has more clout than we do.  I propose we carry their patch in the meantime.  The patch is conditioned on `stdenv.targetPlatform.isMips64n64` in order to avoid mass-rebuilds.

This plus #161162 can build `nix_2_4` natively and can cross-build `pkgsCross.mips64el-linux-gnuabi64.pkgsStatic.nix_2_4` from x86_64.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [X] mips64el-linux-muslabi64 (cross from x86_64-linux)
  - [X] mips64el-linux-gnuabi64 (cross from x86_64-linux)
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/167489
base-commit: b6966d911da89e5a7301aaef8b4f0a44c77e103c
