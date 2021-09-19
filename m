From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustPackage breaks with keepBuildTree or in nix-shell
Date: Sun, 19 Sep 2021 17:37:48 +0000
Message-ID: <138554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138554
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Adding `nativeBuildInputs = [ keepBuildTree ]` to a derivation built with `buildRustPackage` (or building in nix-shell) breaks:
```
$ nix-build -A spotifyd    # after adding keepBuildTree to nativeBuildInputs
...
Executing cargoSetupPostPatchHook
Validating consistency between /build/source//Cargo.lock and /build/spotifyd-0.3.2-vendor.tar.gz/Cargo.lock
/nix/store/y56fwb7pp4h2m017w80jmmcd4wsm2iff-diffutils-3.7/bin/diff: /build/source//Cargo.lock: No such file or directory
/nix/store/y56fwb7pp4h2m017w80jmmcd4wsm2iff-diffutils-3.7/bin/diff: /build/spotifyd-0.3.2-vendor.tar.gz/Cargo.lock: No such file or directory
ERROR: Missing Cargo.lock from src. Expected to find it at: /build/source//Cargo.lock
Hint: You can use the cargoPatches attribute to add a Cargo.lock manually to the build.
builder for '/nix/store/smjh4g3f626v43m6abcv5pcz9k3g0yii-spotifyd-0.3.2.drv' failed with exit code 1
```
The problem seems to be that [cargo-setup-hook.sh](https://github.com/NixOS/nixpkgs/blob/a54d2e72e282f2bc68c49f82c735cf664244ec75/pkgs/build-support/rust/hooks/cargo-setup-hook.sh) assumes the build will always happen in `$NIX_BUILD_TOP`, but that's not the case when e.g. using `keepBuildTree` (which puts the build in `$out/.build`) or when using nix-shell (which puts the build wherever the user ran it from).

### Expected behavior
I expect buildRustPackage to not break when using `keepBuildTree` (like plain stdenv.mkDerivation) and to work in `nix-shell` (also like stdenv.mkDerivation).

### Additional context
The `nix-shell` case can be worked around with `export NIX_BUILD_TOP=$PWD` before running `genericBuild`. (Perhaps this trick can also be used with keepBuildTree, I didn't try.)

### Notify maintainers

### Metadata
Happens on branches release-21.05 and master (a54d2e72e282f2bc68c49f82c735cf664244ec75 @ 2021-09-19).

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138554
