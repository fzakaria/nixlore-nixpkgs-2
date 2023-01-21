From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rust: use {build,host}Platform.{gcc.arch,rustc.flags}
Date: Sat, 21 Jan 2023 03:42:47 +0000
Message-ID: <211868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211868
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This commit causes `rustc` to use `stdenv.hostPlatform.gcc.arch`, if present, to set `-C target-cpu`, and do similarly for the `buildPlatform`.  Commented-out lines to do similarly for `gcc.tune` are included, to be uncommented once `-Z tune-cpu` is stabilized.

This commit also allows passing arbitrary `rustc` flags through `{build,host}Platform.rustc.flags`.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] powerpc64le-linux
  - [ ] aarch64-linux
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211868
base-commit: e9a4c4bd49ec9520caa408dd649485e20de677ce
