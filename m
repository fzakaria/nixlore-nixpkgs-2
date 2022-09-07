From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 1.23.4 -> 1.25.1
Date: Wed, 07 Sep 2022 10:49:48 +0000
Message-ID: <182311.c1239226526@nixpkgs.nixlore.dev>
In-Reply-To: <182311@nixpkgs.nixlore.dev>
References: <182311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182311#issuecomment-1239226526
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with that nix it's still using the original. Try this
```nix
let
    pkgs = import <nixpkgs> {};
    # temporary deno fix
    # deno 1.23.3 before the introduction of tcc
    denoImport = import (builtins.fetchTarball {
        url = "https://github.com/06kellyjac/nixpkgs/archive/817a35be0bfcb9d29146ef89a2d927a315c67f3e.tar.gz";
    }) {};
    denoPkg = denoImport.deno;
in
pkgs.mkShell {
    buildInputs = [
        denoPkg
    ];
}
```
or
```nix
{
    pkgs ? import <nixpkgs> {},
    # temporary deno fix
    # deno 1.23.3 before the introduction of tcc
    denoImport ? import (builtins.fetchTarball {
        url = "https://github.com/06kellyjac/nixpkgs/archive/817a35be0bfcb9d29146ef89a2d927a315c67f3e.tar.gz";
    }) {}
}:
pkgs.mkShell {
    buildInputs = [
        denoImport.deno
    ];
}
```
the main differences are:
1. pull `deno` from the "`denoImport`" copy of `nixpkgs`
2. moved it to point to the new copy that works (this PR) rather than the old copy that worked
