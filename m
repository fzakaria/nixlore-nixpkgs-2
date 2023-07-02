From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: let overrideAttrs accept attrset OR function
Date: Sun, 02 Jul 2023 17:13:38 +0000
Message-ID: <239005.c1616738352@nixpkgs.nixlore.dev>
In-Reply-To: <239005@nixpkgs.nixlore.dev>
References: <239005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239005#issuecomment-1616738352
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, thank you for the implementation, but I noticed, that it does not work all the time. Testing the example from the introduced unittests with `hello` does work, but it does not work anymore with `htop` : 

```nix
nix-repl> (pkgs.hello.overrideAttrs { pname = "hello-overriden"; }).pname
"hello-overriden"

nix-repl> (pkgs.htop.overrideAttrs { pname = "hello-overriden"; }).pname
error:
       … while evaluating a branch condition

         at /nix/store/phn5cahwacv9wjgalygw62x8l4xbl6x3-source/lib/customisation.nix:86:7:

           85|     in
           86|       if builtins.isAttrs result then
             |       ^
           87|         result // {

       … while calling the 'isAttrs' builtin

         at /nix/store/phn5cahwacv9wjgalygw62x8l4xbl6x3-source/lib/customisation.nix:86:10:

           85|     in
           86|       if builtins.isAttrs result then
             |          ^
           87|         result // {

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attempt to call something which is not a function but a set

       at /nix/store/phn5cahwacv9wjgalygw62x8l4xbl6x3-source/pkgs/stdenv/generic/make-derivation.nix:58:21:

           57|           f = self: super:
           58|             let x = f0 super;
             |                     ^
           59|             in

nix-repl>
```

The only difference I could see being significant is that hello has this `finalAttrs` pattern usage

```nix
stdenv.mkDerivation (finalAttrs: {
  pname = "hello";
  version = "2.12.1";
```

where as htop still uses the direct attrset via rec:
```nix
stdenv.mkDerivation rec {
  pname = "htop";
  version = "3.2.2";
```
