From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [feature request] root: make available in pythonPackages and make them work with `python.withPackages`
Date: Tue, 04 Jul 2023 10:15:11 +0000
Message-ID: <241454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241454
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

CERN ROOT (packaged as `root`) provides a Python binding that acts as a bridge between the C++ utilities/analysis code and Python code, which will work only after sourcing the `bin/thisroot.sh` shell script. Inside the script, "$out/lib" of the package `root` will be added to `PYTHON_PATH`, making `import ROOT` works in the Python script.

It would be great to have wrappers of `root` overriden to use the corresponding version of Python inside pythonPackages, which can be `import` ed inside Python projects. The overridden `root` package can be exposed as the `unwrapped` attribute, which is useful for C++ packages with Python bindings such as `hepmc3`. Would this be possible?

Cc: @veprbl

### Steps to reproduce

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.20230604.e7603eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - nixpkgs: `/nix/store/q6p550fq8sx3xxhb256x3pdbxj1r88wm-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241454
