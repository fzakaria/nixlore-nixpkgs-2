From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ksysguard throw message is not helpful
Date: Wed, 29 Mar 2023 06:53:23 +0000
Message-ID: <148452.c1488037668@nixpkgs.nixlore.dev>
In-Reply-To: <148452@nixpkgs.nixlore.dev>
References: <148452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148452#issuecomment-1488037668
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revisiting this in a new year, knowing more nixlang, I had the idea to catch the throw in the filter function, and that works. Here's what I did:

```nix
{ config, pkgs, lib, ... }:
let
  # filter out throws and non-derivations
  dervsFrom = s: builtins.filter (x: (builtins.tryEval x).success && (lib.isDerivation x)) (builtins.attrValues s);
in {
  environment.systemPackages = with pkgs; []
    ++ dervsFrom plasma5Packages.kdeGear
    ++ dervsFrom plasma5Packages.kdeFrameworks
    ++ dervsFrom plasma5Packages.plasma5;
}
```

It would be cool if there were a lib function for this (let's be real: there probably is but good luck finding it).
