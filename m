From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Idris2: Split builtin packages into outputs
Date: Tue, 11 Jan 2022 21:00:57 +0000
Message-ID: <154649.rc782521880@nixpkgs.nixlore.dev>
In-Reply-To: <154649.patch.3ca9ce2814f3@nixpkgs.nixlore.dev>
References: <154649@nixpkgs.nixlore.dev> <154649.patch.3ca9ce2814f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154649#discussion_r782521880
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/idris2-modules/with-packages.nix b/pkgs/development/idris2-modules/with-packages.nix
> @@ -0,0 +1,18 @@
> +{ lib, makeWrapper, symlinkJoin, callPackage, idris2, ... }: packages:
> +
> +let
> +  name = idris2.name;
> +  paths = lib.closePropagation packages;
> +in symlinkJoin {

In  `idris.with-packages`, they use `lib.appendToName "with-packages"` here. Unfortunately, running `nix run .#idris2` will fail because it would expect a `idris2-with-packages` binary, which we don't have.

Idris has the same problem actually (`nix run .#idris` results in an error). Not sure if they know.
