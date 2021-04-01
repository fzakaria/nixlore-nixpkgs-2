From: "dshkyra" <dshkyra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot download dhcpch patch
Date: Thu, 01 Apr 2021 14:36:29 +0000
Message-ID: <118253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118253
X-GitHub-Login: dshkyra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
An error occurs when trying to fetch dhcpcd patch
```
trying https://roy.marples.name/cgit/dhcpcd.git/patch/?id=114870290a8d3d696bc4049c32eef3eed03d6070
% Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
Dload  Upload   Total   Spent    Left  Speed
0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download ?id=114870290a8d3d696bc4049c32eef3eed03d6070 from any mirror
error: build of '/nix/store/5n6flp80wx1dcmxkvpxii1l3c0nawqzd-?id=114870290a8d3d696bc4049c32eef3eed03d6070.drv' failed
```
**To Reproduce**
Steps to reproduce the behavior:
1. Fetch the patch in `nix repl`:
    ```
    pkgs = import <nixpkgs> {}
    pkgs.fetchpatch { 
        url = "https://roy.marples.name/cgit/dhcpcd.git/patch/?id=114870290a8d3d696bc4049c32eef3eed03d6070";
        sha256 = "0kzpwjh2gzvl5lvlnw6lis610p67nassk3apns68ga2pyxlky8qb"; 
    }
    ```
    Output:
    ```
    «derivation /nix/store/imrvq9jyhlfzqjnszywzyx00x0k30z1y-?id=114870290a8d3d696bc4049c32eef3eed03d6070.drv»
    ```
2. Try to realise the derivation (--check flag just in case the derivation is already built)
    ```
    nix-store --realise --check /nix/store/imrvq9jyhlfzqjnszywzyx00x0k30z1y-?id=114870290a8d3d696bc4049c32eef3eed03d6070.drv
    ```
    Output:
    ```
    checking outputs of '/nix/store/imrvq9jyhlfzqjnszywzyx00x0k30z1y-?id=114870290a8d3d696bc4049c32eef3eed03d6070.drv'...
    
    trying https://roy.marples.name/cgit/dhcpcd.git/patch/?id=114870290a8d3d696bc4049c32eef3eed03d6070
      % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                     Dload  Upload   Total   Spent    Left  Speed
      0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
    curl: (22) The requested URL returned error: 404
    error: cannot download ?id=114870290a8d3d696bc4049c32eef3eed03d6070 from any mirror
    builder for '/nix/store/imrvq9jyhlfzqjnszywzyx00x0k30z1y-?id=114870290a8d3d696bc4049c32eef3eed03d6070.drv' failed with exit code 1
    error: build of '/nix/store/imrvq9jyhlfzqjnszywzyx00x0k30z1y-?id=114870290a8d3d696bc4049c32eef3eed03d6070.drv' failed
    ```
**Expected behavior**
The derivation can be built successfully.

**Screenshots**
N/A

**Additional context**
The package is needed on Linux and doesn't really affect MacOS.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.4`
 - channels(user): `""`
 - channels(root): `"nixpkgs-20.09pre221814.10100a97c89"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118253
