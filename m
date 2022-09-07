From: "soundstep" <soundstep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 1.23.4 -> 1.25.1
Date: Wed, 07 Sep 2022 09:58:15 +0000
Message-ID: <182311.c1239175109@nixpkgs.nixlore.dev>
In-Reply-To: <182311@nixpkgs.nixlore.dev>
References: <182311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182311#issuecomment-1239175109
X-GitHub-Login: soundstep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
New to Nix here.
I get this is temporary, but FYI this is what I'm getting using the fix in the first comment in my `default.nix`.
I'm on a mac m1.
I think this is the tinycc issue you are talking about?
```
let
    getpkgs = import <nixpkgs>;
    pkgs = getpkgs {};
    # temporary deno fix
    # deno 1.23.3 before the introduction of tcc
    denoImport = import (builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/e703a434b7210164d8042585509b6e87eb3fadb6.tar.gz";
    }) {};
    denoPkg = pkgs.deno;
in
    pkgs.mkShell {
        buildInputs = [
            denoPkg
        ];
    }
```
Gives me the:
```
error: Package ‘tcc-unstable-2022-07-15’ in /nix/store/hjxd6dd89ky8whv01ld0s5s85hgmpkk3-nixpkgs/nixpkgs/pkgs/development/compilers/tinycc/default.nix:76 is marked as broken, refusing to evaluate.
```
Full output:
https://app.warp.dev/block/qZENfW2QLHPLcFvMVsNEZI
