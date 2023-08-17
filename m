From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: signumone-ks
Date: Thu, 17 Aug 2023 09:04:22 +0000
Message-ID: <249710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249710
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build -I . -A signumone-ks` on master

### Build log
```
these 2 derivations will be built:
  /nix/store/m8sc7i1axqgqmn90xw526mzh4fxrbd69-signumone-ks-3.1.3.deb.drv
  /nix/store/zjjpbahk9qxsdrw82plm4dvzjpb4w9rk-signumone-ks-3.1.3.drv
building '/nix/store/m8sc7i1axqgqmn90xw526mzh4fxrbd69-signumone-ks-3.1.3.deb.drv'...

trying https://cdn-dist.signum.one/3.1.3/signumone-ks-3.1.3.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0  6209    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 530
error: cannot download signumone-ks-3.1.3.deb from any mirror
error: builder for '/nix/store/m8sc7i1axqgqmn90xw526mzh4fxrbd69-signumone-ks-3.1.3.deb.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://cdn-dist.signum.one/3.1.3/signumone-ks-3.1.3.deb
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0  6209    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 530
       > error: cannot download signumone-ks-3.1.3.deb from any mirror
       For full logs, run 'nix log /nix/store/m8sc7i1axqgqmn90xw526mzh4fxrbd69-signumone-ks-3.1.3.deb.drv'.
error: 1 dependencies of derivation '/nix/store/zjjpbahk9qxsdrw82plm4dvzjpb4w9rk-signumone-ks-3.1.3.drv' failed to build
```
### Additional context

Detected when reviewing https://github.com/NixOS/nixpkgs/pull/249311 locally

### Notify maintainers

@wolfangaukang

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.10, NixOS, 23.11 (Tapir), 23.11.20230814.6e28791`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(katexochen): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/fdy2b9n83ksarxhddniyb6wxzh9628g6-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249710
