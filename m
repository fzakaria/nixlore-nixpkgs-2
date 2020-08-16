From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustPackage: honor NIX_BUILD_CORES
Date: Sun, 16 Aug 2020 14:16:05 +0000
Message-ID: <95595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95595
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Building packages that use `buildRustPackage` always try to use all cores, independent of `NIX_BUILD_CORES` (`--cores` argument to nix-build)

**To Reproduce**
Run `nix-build '<nixpkgs>' --check -A nix-index --cores 1`, and observe that it spawns many rustc processes (depending on the amount of available processors).

**Expected behavior**
The `buildRustPackage` function should pass `$NIX_BUILD_CORES` as `--jobs` argument to cargo.

**Additional notes**
Fixing this will probably cause a rebuild of all rust packages, so should we batch this with other changes to the cargo builder?

**Notify maintainers**
@zowoq @bhipple @Mic92 @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95595
