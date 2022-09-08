From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: nativeBuildInputs do not work
Date: Thu, 08 Sep 2022 09:04:05 +0000
Message-ID: <190289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190289
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Derivations defined with pkgs are not compatible with cross compilation as defined in Nixpkgs manual.
This is the case for all derivation defined in NixOS modules.

### Steps To Reproduce

Following derivation fails to build, since pkgs is used:
```nix
with (import <nixpkgs> { crossSystem.system = "aarch64-linux"; });
runCommand "bad" { nativeBuildInputs = [ jq ]; } "jq > $out"
```
Following dervation builds, since __splicedPackages is used:
```nix
with (import <nixpkgs> { crossSystem.system = "aarch64-linux"; }).__splicedPackages;
runCommand "good" { nativeBuildInputs = [ jq ]; } "jq > $out"
```
The NixOS module system uses not __splicedPackages and therefor all derivations defined with pkgs which depends on nativeBuildInputs will fail to cross compile.

### Workaround

Select the package by hand and do not use stdenv cross compilation automatism:
```nix
with (import <nixpkgs> { crossSystem.system = "aarch64-linux"; });
runCommand "workaround" { } "${pkgsBuildBuild.jq}/bin/jq > $out"
```
### Expected behavior

Derivations defined in NixOS modules can be cross compiled.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190289
