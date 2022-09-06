From: "cherryblossom000" <cherryblossom000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zld fails to build
Date: Tue, 06 Sep 2022 03:33:15 +0000
Message-ID: <189952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189952
X-GitHub-Login: cherryblossom000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build '<nixpkgs>' -A zld`

### Build log
```
these 2 derivations will be built:
  /nix/store/i9abs3d039b60m5x6wlmpr0kxzj1krsx-source.drv
  /nix/store/92vvs8ba68w37sfcvhj6g7v8m3k79jn5-zld-1.3.4.drv
building '/nix/store/i9abs3d039b60m5x6wlmpr0kxzj1krsx-source.drv'...

trying https://github.com/michaeleisel/zld/releases/download/1.3.4/zld.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 2306k  100 2306k    0     0  1819k      0  0:00:01  0:00:01 --:--:--     0
unpacking source archive /private/tmp/nix-build-source.drv-0/zld.zip
error: hash mismatch in fixed-output derivation '/nix/store/i9abs3d039b60m5x6wlmpr0kxzj1krsx-source.drv':
         specified: sha256-4yTh5Ky+8WfqtudAsyWiPB982CsqjR3tsYk24Gdm7ec=
            got:    sha256-w1Pe96sdCbrfYdfBpD0BBXu7cFdW3cpo0PCn1+UyZI8=
error: 1 dependencies of derivation '/nix/store/92vvs8ba68w37sfcvhj6g7v8m3k79jn5-zld-1.3.4.drv' failed to build
```
### Additional context
```console
❯ nix-instantiate --eval -E '(import <nixpkgs> {}).lib.version'
"22.11pre405756.21de2b973f9"
```
### Notify maintainers

@rgnns

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.10.3`
 - channels(cherryblossom): `"darwin, home-manager, nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189952
