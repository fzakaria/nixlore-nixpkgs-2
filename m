From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use of $NIX_BUILD_TOP considered harmful
Date: Sun, 04 Sep 2022 06:57:42 +0000
Message-ID: <189691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189691
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Nix expressions that rely on `$NIX_BUILD_TOP` may break under `nix-shell` (or when using `nativeBuildInputs = [ keepBuildTree ]`), so let's try to avoid it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Find a package that uses `$NIX_BUILD_TOP`, e.g. `spotifyd` via cargo setup hook: `nix-shell -A spotifyd`
2. Run `genericBuild` inside the shell.
3. Watch it fail trying to work with files inside `$NIX_BUILD_TOP` (when the files actually are in `$PWD`).

### Expected behavior
Builds work both with `nix-build` _and_ `nix-shell` (not fail in the latter case).

### Additional context
A workaround for the `nix-shell` breakage could be exporting `$NIX_BUILD_TOP` before invoking any build code. (`nix develop` has code for that?) But it wouldn't fix the `keepBuildTree` case.

### Notify maintainers

### TODO list
* [x] cargo setup hook: https://github.com/NixOS/nixpkgs/issues/138554
* [ ] `writableTmpDirAsHome` setup hook: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/writable-tmpdir-as-home.sh
* [ ] [buildBazelPackage](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-bazel-package/default.nix)
* [ ] Most other packages referring to `$NIX_BUILD_TOP`. (Some are harmless, need to check them.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189691
