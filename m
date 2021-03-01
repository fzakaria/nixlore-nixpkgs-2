From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yosys should not be built with debug flags
Date: Mon, 01 Mar 2021 02:50:32 +0000
Message-ID: <114719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114719
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
According to https://github.com/YosysHQ/yosys/blob/master/Makefile the default value for ENABLE_NDEBUG is being used. Which produces unoptimized output with debug symbols and verbose logging. It also causes SymbiFlow/symbiflow-examples#120 due to some asserts being too strict.

**To Reproduce**
Add https://github.com/CajuM/nur-packages/tree/up as an overlay and try to build https://github.com/SymbiFlow/symbiflow-examples/tree/master/xc7/counter_test
I use the following shell.nix:
```nix
{ pkgs ? import <nixpkgs> { } }:

let
  mySymbiflow-arch-defs = with pkgs; symbiflow-arch-defs {
    devices = [ "xc7a100t" ];
  };

  arty100TEnv = with pkgs; stdenv.mkDerivation {
    name = "arty100t-env";
    nativeBuildInputs = [
      python3Packages.xc-fasm
      mySymbiflow-arch-defs
      prjxray-db
      prjxray-tools
      vtr
      yosys
      symbiflow-yosys-plugins
      xc3sprog
    ];
  };

in

arty100TEnv
```
**Expected behavior**
The build produces optimized output, the debug symbols may still be of use. And if the asserts are unneeded, they should not be triggered.

**Additional context**
I'm currently trying to update symbiflow in my nur-packages. And I'm stuck because of SymbiFlow/symbiflow-examples#120

**Notify maintainers**
@thoughtpolice
@VShell
@emilazy

Maintainer information:
```yaml
attribute:
  - yosys
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114719
