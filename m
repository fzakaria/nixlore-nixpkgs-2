From: "stackshadow" <stackshadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: file 'REPEAT' was not found in the Nix search path
Date: Tue, 08 Mar 2022 20:45:09 +0000
Message-ID: <163374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163374
X-GitHub-Login: stackshadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Can not install an simple expression with `nix-env`. I always get the error
`error: file 'REPEAT' was not found in the Nix search path (add it using $NIX_PATH or -I)`

### Steps To Reproduce
Steps to reproduce the behavior:

Create two files:

Dockerfile
```Dockerfile
FROM nixos/nix:latest AS base

RUN nix-channel --update

RUN nix-env -i gnumake gnupg

COPY ./ /usr/src/broken/

RUN cd /usr/src/broken/ && \
    nix-env -iA package -f expression.nix 
```
expression.nix
```nix
{ system ? builtins.currentSystem }:
let
  pkgs = import <nixpkgs> { inherit system; };
  lib = pkgs.lib;
  inherit (pkgs) buildGoModule fetchFromGitHub;
  inherit (lib) sourceByRegex;

in
{
  package = pkgs.writers.writeBash "/bin/some-clean" ''
    echo "Dummy"
  '';
}
```
And run

`docker build .`

### Expected behavior
The simple script is installed in the env :)

### Metadata
```console
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.25`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163374
