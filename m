From: "thlr1" <thlr1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Erlang 24 fails to build with default openssl package
Date: Mon, 27 Feb 2023 08:49:49 +0000
Message-ID: <218575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218575
X-GitHub-Login: thlr1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Open a `nix-shell` With the following `shell.nix`
```
{
  pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/c95bf18beba4290af25c60cbaaceea1110d0f727.tar.gz") {}
}:

let
  erlang = pkgs.erlangR24.override {
    version = "24.1.7";
    sha256 = "R4rZVMn9AGvOy31eA1dsz2CFMKOG/cXkbLaJtT7zBrU=";
  };
in
pkgs.mkShell {
  buildInputs = [ erlang ];
}
```
2. Wait for erlang to build. It should fail.

### Build log

https://gist.github.com/thlr1/e558f0bdb076b7e2d276ea27a3bb54d3

### Additional context

The build works with `openssl_1_1` as the openssl package :
```
let erlang = pkgs.erlangR24.override {
    version = "24.1.7";
    sha256 = "R4rZVMn9AGvOy31eA1dsz2CFMKOG/cXkbLaJtT7zBrU=";
    opensslPackage = pkgs.openssl_1_1;
  };
```
### Notify maintainers

@ankhers @Br1ght0ne @DianaOlympos @gleber @minijackson @yurrriq

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.94, NixOS, 23.05 (Stoat), 23.05.20230222.988cc95`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
Edit : tagging my personal account here also @thlr

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218575
