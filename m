From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hplip fails to build on `aarch64-linux` for multiple reasons
Date: Mon, 28 Feb 2022 02:47:19 +0000
Message-ID: <162141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162141
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The recent fixes to disable `imageProcessor` in hplip didn't seem to properly work on `aarch64-linux`, making the whole package fail with a cryptic error. Additionally, due to a **dependency failure in PyQt5**, the package further refuses to build unless it's disabled.

### Steps To Reproduce
Steps to reproduce the behavior:
1. be an aarch64-linux user
2. `nix build nixpkgs#hplip`
3. watch it fail due to PyQt5 failure
4. Realize that PyQt5 support can be disabled
5. `nix build --impure --expr '(builtins.getFlake "nixpkgs").legacyPackages.aarch64-linux.hplip.override { withQt5 = false; }'`
6. Watch it fail again with `-lImageProcessor`-related errors

### Expected behavior
hplip works

### Screenshots
n/a

### Additional context
Current unstable as of writing this is `github:nixos/nixpkgs/7f9b6e2babf232412682c09e57ed666d8f84ac2d`.

### Notify maintainers

cc @ttuegel as maintainer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162141
