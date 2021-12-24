From: "jpdoyle" <jpdoyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `ocamlfind printconf destdir` is in `/nix/store` after 21.11 update
Date: Fri, 24 Dec 2021 17:23:27 +0000
Message-ID: <152028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152028
X-GitHub-Login: jpdoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
With the following nix channels:
```
nixos https://nixos.org/channels/nixos-21.11
nixos-old https://nixos.org/channels/nixos-21.05
```
I see the following outputs:
```
$ nix-shell -E 'with (import <nixos> {}); mkShell { buildInputs = [ ocaml-ng.ocamlPackages_4_12.findlib ]; }' --command 'ocamlfind printconf destdir'
/nix/store/hrm5l8wmhs27dyh4ara71wi4xmd4fbnf-ocaml-findlib-1.9.1/lib/ocaml/4.12.0/site-lib
$ nix-shell -E 'with (import <nixos-old> {}); mkShell { buildInputs = [ ocaml-ng.ocamlPackages_4_12.findlib ]; }' --command 'ocamlfind printconf destdir'
/nix/store/knnrpc2i9f68vscyzkwhj35qdpqf99rk-nix-shell/lib/ocaml/4.12.0/site-lib/
```
This causes a custom z3 build script I have that tries to install via `ocamlfind` to fail with:
```
installing
install flags: SHELL=/nix/store/l0wlqpbsvh1pgvhcdhw7qkka3d31si7k-bash-5.1-p8/bin/bash install
WARNING: installing files/directories (/nix/store/6crdaf03mx9pb32gp40z298v26c9hs6c-ocaml-findlib-1.9.1/lib/ocaml/4.12.0/site-lib) that are not in the install prefix (/nix/store/ghs5wg752pismc15hvlsihlbknkcdpyj-z3-4.8.5).
ocamlfind: Cannot mkdir /nix/store/6crdaf03mx9pb32gp40z298v26c9hs6c-ocaml-findlib-1.9.1/lib/ocaml/4.12.0/site-lib/Z3: Permission denied
```
this _might_ be related to https://github.com/NixOS/nixpkgs/issues/121991 ? But I'm not 100% sure

### Notify maintainers

@maggesi @vbmithr

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.334684.1158f346391, nixos-master, nixos-old-21.05.4646.3f0e4de0c2d, nixos-unstable-22.05pre340324.eac07edbd20, nixos-unstable-small-22.05pre340352.3d91acc39a3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152028
