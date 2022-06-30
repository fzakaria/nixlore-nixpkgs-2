From: "khaled" <khaled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom-us hash mismatch on x86_64-darwin
Date: Thu, 30 Jun 2022 18:49:31 +0000
Message-ID: <179735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179735
X-GitHub-Login: khaled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Zoom package has incorrect hash for x86_64-darwin.

### Steps To Reproduce
Steps to reproduce the behavior:
```
❯ NIXPKGS_ALLOW_UNFREE=1 nix shell nixpkgs#zoom-us --impure
error: hash mismatch in fixed-output derivation '/nix/store/kh53rqb08kiiym2m6ickn77dcyi2rlp0-Zoom.pkg.drv':
         specified: sha256-A31HO8MR4njXqg6uXeLXjj65f6KmJ8Br+RO1uEIyA90=
            got:    sha256-BJQaTMMEnfzhqMyJni8cK/7k3gyQE/EYNf6K08HQLKA=
error: 1 dependencies of derivation '/nix/store/am9nlhfxbvcqapqv4k8v1pw9yp7n0sj9-zoom-5.10.4.6592.drv' failed to build
```
### Expected behavior
Should install successfully


### Notify maintainers
@danbst @tadfisher @doronbehar

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.5.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.1`
 - channels(xxxyyy): `"darwin"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179735
