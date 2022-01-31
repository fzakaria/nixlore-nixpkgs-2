From: "tdillenburg" <tdillenburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocamlPackages.cpdf hash mismatch
Date: Mon, 31 Jan 2022 10:37:06 +0000
Message-ID: <157502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157502
X-GitHub-Login: tdillenburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm getting a hash mismatch error trying to add `ocamlPackages.cpdf`.
```
error: hash mismatch in fixed-output derivation '/nix/store/8fmpxwj2ign7kana5c8m1pbic62qp8sl-source.drv':
         specified: sha256-QQfCT4LXtwwypHSfkacFYIYsa8/puv4ie+HWEtFpRl8=
            got:    sha256-lEduWjoVQ70jVFSTm0BJc/THKvG+MhUrNu/IaJMQveI=
error: 1 dependencies of derivation '/nix/store/16prrgldqv6300ahwlq2a8j3kx1cjivw-ocaml4.12.0-cpdf-2.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k4avw4m13s34n7vybs2m98b464vrlmhi-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/00j603hw61d6pzmd7jzp1k245cyl01ji-nixos-system-pc-22.05pre349657.5bb20f9dc70.drv' failed to build
```
I suppose this is due to 0e4c2ff9b9fc017425df352d785efcd5d57aa4ee. Can you please check the sha256 hash?

### Notify maintainers
@vbgl

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.174, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(tiago): `"home-manager, nixos-22.05pre349657.5bb20f9dc70, nur"`
 - channels(root): `"nixos-22.05pre349657.5bb20f9dc70"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157502
