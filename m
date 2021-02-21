From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git error when running nix-prefetch-git on some repositories
Date: Sun, 21 Feb 2021 16:28:29 +0000
Message-ID: <113926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113926
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running nix-prefetch-git on some repositories, the following error is thrown:
`fatal: git cat-file: could not get object info`
This is the case for repositories with submodules. And if any submodule points to a ref outside a branch.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-prefetch-git --builder --url https://github.com/decaf-emu/decaf-emu.git --out source --rev 6feb1be1db3938e6da2d4a65fc0a7a8599fc8dd6 --fetch-submodules`

**Expected behavior**
The above command ought complete successfully.

**Notify maintainers**
@thomasjm

**Context**
The above command was taken from fetchFromGitHub. The error was seen when trying to build a derivation with:
```nix
fetchFromGitHub {
  owner = "decaf-emu";
  repo = "decaf-emu";
  fetchSubmodules = true;
  rev = "6feb1be1db3938e6da2d4a65fc0a7a8599fc8dd6";
  sha256 = "1aa1ld00vczzndb3iy7i8zll4175gx20zgz003n5f03113jpr3as";
}
```
The offending submodule in this case is:
`
 4b796627ad0fa42640f5fdb96f23c4a0d9ee084f libraries/gsl-lite (4b79662)
`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113926
