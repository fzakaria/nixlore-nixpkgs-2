From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] gcc: fix Hydra builds for bootstrapTools.mips64el-linux-gnuabin32
Date: Fri, 05 Aug 2022 18:10:06 +0000
Message-ID: <185284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185284
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The Hydra builds for `bootstrapTools.mips64el-linux-gnuabin32.build` are [currently failing](https://hydra.nixos.org/build/185312308/log/tail) due to `make-bootstrap-files.nix` expecting to find libraries in `$PREFIX/lib`, whereas on mips gcc uses the slightly awkward IRIX convention:

```
$PREFIX/lib   = mips32
$PREFIX/lib32 = mips64n32
$PREFIX/lib64 = mips64n64
```

We already work around a similar problem on x86_64 by creating symlinks from `lib64` to `lib`.  This PR disables that workaround if `isMips64n32` and enables an analogous workaround to link `lib32` to `lib`.

###### Things done

- Built on platform(s)
  - [x] powerpc64le-linux (cross to mips64n32)
  - [x] mips64n32-linux (bootstrap from newly-built bootstrap-files, up to `hello`)
- [X] Tested compilation of many packages that depend on this change
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/185284
base-commit: b02b965b0d4dab6668c80319371c442798bad733
