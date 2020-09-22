From: "stephaneyfx" <stephaneyfx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some cursor themes contain empty cursor files (numix-cursor-theme, capitaine-cursors)
Date: Tue, 22 Sep 2020 17:36:57 +0000
Message-ID: <98481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98481
X-GitHub-Login: stephaneyfx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Some cursor packages (e.g. `numix-cursor-theme` and `capitaine-cursors`) contain zero-byte cursor files, causing applications to fall back to the default X cursor theme.

**To Reproduce**
Build the `numix-cursor-theme` package.
```sh
nix-build 'https://github.com/NixOS/nixpkgs/archive/master.tar.gz' -A numix-cursor-theme
```

Inspect the resulting files in `result/share/icons/Numix-Cursor/cursors`.
```sh
ls -l result/share/icons/Numix-Cursor/cursors
```

**Expected behavior**
The cursor files are valid (notably not empty).

**Actual behavior**
The cursor files are empty (size of zero bytes).

**Additional context**
The issue started with commit 35deaa45a182d18858ae56c300ab786bdb6cb621. Other packages are affected (e.g. `capitaine-cursors`). The build output contains errors and warnings:

```
# For numix-cursor-theme
Unknown option -f
FAIL: src/config/alias.cursor xcursorgen: PNG error while reading x1/alias.png

# For capitaine-cursors
Warning: Option --without-gui= is deprecated
Unknown option -e
xcursorgen: PNG error while reading x1/alias.png
```

This reproduces the issue:
```sh
nix-build 'https://github.com/NixOS/nixpkgs/archive/35deaa45a182d18858ae56c300ab786bdb6cb621.tar.gz' -A numix-cursor-theme
```

The generated cursor files are valid with the previous commit:
```sh
nix-build 'https://github.com/NixOS/nixpkgs/archive/a45e68be364d751414a406bf78fadf9b60f8c606.tar.gz' -A numix-cursor-theme
```

**Notify maintainers**
@jtojnar 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0-7648-generic, Pop!_OS, 18.04 LTS`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixpkgs-20.09pre236138.970b2b853d4"`
 - channels(stephane): `"home-manager, nixpkgs-21.03pre243895.72b9660dc18"`
 - nixpkgs: `/home/stephane/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem (non-exhaustive)
attribute:
  - numix-cursor-theme
  - capitaine-cursors
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98481
