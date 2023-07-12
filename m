From: "felixscheinost" <felixscheinost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: terraform: `override` does not work
Date: Wed, 12 Jul 2023 18:14:14 +0000
Message-ID: <243121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243121
X-GitHub-Login: felixscheinost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`terraform.override` is not working at all. Not sure when it was broken or if it ever worked.

(Seems to be introduced here 80319c123876064df40235eb21ab9ddd2d5a241a, seems to have the same bug there as well)

### Steps To Reproduce
```
$ nix repl
nix-repl> pkgs = import <nixpkgs> {}  
nix-repl> pkgs.terraform.override (x: {})                       
error: attribute 'override' missing

       at /nix/store/fczavn7i5515mxdcqjc4j3bkfishr1fj-source/pkgs/applications/networking/cluster/terraform/default.nix:112:27:

          111|             override = x:
          112|               (pluggable (terraform.override x)).withPlugins plugins;
             |                           ^
          113|           };
```
Line 112 is here: https://github.com/NixOS/nixpkgs/blob/5aa7c26001fd8578c2a65f45b858015dd5f7b2b2/pkgs/applications/networking/cluster/terraform/default.nix#L111-L112

In this case `terraform` is `(generic attrs)`, `attrs` being `{ version = , ...`

`generic attrs` then is `buildGoModule {... }`.

Am I understanding correctly that `.override` comes from `callPackage`? If yes, then it makes sense that `.override` doesn't work.

I think the easiest fix would be if the the "whole" result of `callPackage` would be exposed in `all-packages.nix`.

I can't think of a better fix

### Notify maintainers

@marsam

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243121
