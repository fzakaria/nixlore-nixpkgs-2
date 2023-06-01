From: "d3zd3z" <d3zd3z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ocamlPackages.ocplib-endian and others
Date: Thu, 01 Jun 2023 19:58:55 +0000
Message-ID: <235448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235448
X-GitHub-Login: d3zd3z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. I have the following shell.nix:
```
{ pkgs ? import <unstable> {} }:
let
  ocamlPackages = pkgs.ocaml-ng.ocamlPackages_5_0;
  # ocamlPackages = pkgs.ocaml-ng.ocamlPackages_4_14;

in
  pkgs.mkShell {
    buildInputs = with ocamlPackages; [
      containers
    ];
  }
```
### Build log
[Build failure](https://gist.github.com/d3zd3z/59ece60bbeaf9c9cff6da84c4b70aa44)

### Additional context

I discovered this as this is a test dependency of `containers`. The `bytes` package should be present as a dummy, and running
```
$ ocamlfind query bytes
 /nix/store/aqcaf9ynkw1lkhpi7vfda0j0ycjfcc08-ocaml5.0.0-findlib-1.9.6/lib/ocaml/5.0.0/site-lib/bytes
```
does work as expected.

### Notify maintainers

vbgl

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.112, NixOS, 22.11 (Raccoon), 22.11.4426.c8a17ce7abc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(davidb): `"unstable"`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235448
