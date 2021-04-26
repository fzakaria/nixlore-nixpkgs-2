From: "juev" <juev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: undefined variable 'disablede' at python2-packages.nix
Date: Mon, 26 Apr 2021 20:13:39 +0000
Message-ID: <120781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120781
X-GitHub-Login: juev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```bash
❯ nix-shell
unpacking 'https://github.com/DavHau/pypi-deps-db/tarball/ab522f2d3255789f1ef97fa7c83d4342be156e67'...
warning: dumping very large path (> 256 MiB); this may run out of memory
error: undefined variable 'disablede' at /nix/store/7yrzsyqw44dzcl7s7q8wlarbhvlxm1q1-nixpkgs-21.05pre285539.32f7980afb5/nixpkgs/pkgs/top-level/python2-packages.nix:641:10
(use '--show-trace' to show detailed location information)
```
**To Reproduce**
Steps to reproduce the behavior:
1. We have 2 files:
    requirements.txt
    ```plain
    lxml==4.2.3
    python-jenkins==1.1.0
    zabbix-api==0.5.3
    requests==2.19.1
    grafana-api-client==0.2.0
    ```
    shell.nix
    ```nix
    let
      mach-nix = import (builtins.fetchGit {
        url = "https://github.com/DavHau/mach-nix/";
        ref = "refs/tags/3.2.0";
      }) {
        # optionally bring your own nixpkgs
        pkgs = import <nixpkgs> {};
    
        # optionally specify the python version
        python = "python27";
      };
      ansible = mach-nix.mkPython rec {
        requirements = builtins.readFile ./requirements.txt;
      };
    in mach-nix.nixpkgs.mkShell {
      buildInputs = [
       ansible
      ];
      shellHook = ''
         export PYTHONPATH=${ansible}/lib/python2.7/site-packages/
      '';
    ```
2. Run:
    ```bash
    nix-shell
    ```
**Expected behavior**
We have new shell with all packages: python27 and python-packages from requirements.txt

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```plain
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.4.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(d.evsyukov): `"darwin, home-manager, nixpkgs-21.05pre285539.32f7980afb5"`
 - nixpkgs: `/Users/d.evsyukov/.nix-defexpr/channels/nixpkgs`
```
What **disablede** is? Maybe you mean **disabled**??

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120781
