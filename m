From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: add licensing information
Date: Sat, 24 Jun 2023 06:07:11 +0000
Message-ID: <238456.c1605282479@nixpkgs.nixlore.dev>
In-Reply-To: <238456@nixpkgs.nixlore.dev>
References: <238456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238456#issuecomment-1605282479
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes `attribute 'noinfo' missing` error when building with *doc* packages.

It can be reproduced with:
```sh
nix-instantiate --expr 'with import <nixpkgs> {}; texlive.combine { inherit (texlive) scheme-full; pkgFilter = (pkg: builtins.elem pkg.tlType [ "run" "bin" "doc"]); }'
```
This command results in the following error message:
```
error:
       … while calling the 'derivationStrict' builtin

         at //builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'texlive-combined-2022'
         whose name attribute is located at /nix/store/6y81y7ishz9az02ix5a815s9dglap7lx-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:303:7

       … while evaluating attribute 'passAsFile' of derivation 'texlive-combined-2022'

         at /nix/store/6y81y7ishz9az02ix5a815s9dglap7lx-nixpkgs/nixpkgs/pkgs/build-support/trivial-builders/default.nix:88:7:

           87|       inherit buildCommand name;
           88|       passAsFile = [ "buildCommand" ]
             |       ^
           89|         ++ (derivationArgs.passAsFile or []);

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'noinfo' missing

       at /nix/store/6y81y7ishz9az02ix5a815s9dglap7lx-nixpkgs/nixpkgs/pkgs/tools/typesetting/tex/texlive/default.nix:188:31:

          187|           meta = {
          188|             license = map (x: lib.licenses.${x}) (args.license or []);
             |                               ^
          189|           };
```
