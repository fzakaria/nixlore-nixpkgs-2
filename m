From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: staruml
Date: Thu, 17 Aug 2023 08:50:53 +0000
Message-ID: <249705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249705
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build -I . -A staruml` on master

### Build log
```
these 2 derivations will be built:
  /nix/store/21lavas6j2lfmghjn5plfm4qvxy6k1hy-StarUML_4.1.6_amd64.deb.drv
  /nix/store/47bivbgkpdxrk6airr9yixp6n9mgcn9x-staruml-4.1.6.drv
building '/nix/store/21lavas6j2lfmghjn5plfm4qvxy6k1hy-StarUML_4.1.6_amd64.deb.drv'...

trying https://staruml.io/download/releases-v4/StarUML_4.1.6_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 25274    0 25274    0     0   145k      0 --:--:-- --:--:-- --:--:--  146k
error: hash mismatch in fixed-output derivation '/nix/store/21lavas6j2lfmghjn5plfm4qvxy6k1hy-StarUML_4.1.6_amd64.deb.drv':
         specified: sha256-CUOdpR8RExMLeOX8469egENotMNuPU4z8S1IGqA21z0=
            got:    sha256-Hy1zxaptZghhlsJXmC4Pd5RB409/8zht/XKIZBYm4ls=
error: 1 dependencies of derivation '/nix/store/47bivbgkpdxrk6airr9yixp6n9mgcn9x-staruml-4.1.6.drv' failed to build
```
### Additional context

Detected when reviewing #249311 locally

Likely fixed by https://github.com/NixOS/nixpkgs/issues/241288

### Notify maintainers

unmaintained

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
GitHub: https://github.com/NixOS/nixpkgs/issues/249705
