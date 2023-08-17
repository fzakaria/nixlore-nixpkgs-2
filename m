From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/builders/trivial-builders: improvements
Date: Thu, 17 Aug 2023 13:10:51 +0000
Message-ID: <249721.rc1297201105@nixpkgs.nixlore.dev>
In-Reply-To: <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
References: <249721@nixpkgs.nixlore.dev> <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249721#discussion_r1297201105
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.chapter.md b/doc/builders/trivial-builders.chapter.md
> @@ -1,14 +1,29 @@
> [...]
>  
> -This takes three arguments, `name`, `env`, and `buildCommand`. `name` is just the name that Nix will append to the store path in the same way that `stdenv.mkDerivation` uses its `name` attribute. `env` is an attribute set specifying environment variables that will be set for this derivation. These attributes are then passed to the wrapped `stdenv.mkDerivation`. `buildCommand` specifies the commands that will be run to create this derivation. Note that you will need to create `$out` for Nix to register the command as successful.
> +This takes three arguments, `name`, `env`, and `buildCommand`:
>  
> -An example of using `runCommand` is provided below.
> +* `name` is just the name that Nix will append to the store path in the same way that `stdenv.mkDerivation` uses its
> +  `name` attribute.
> +* `env` is an attribute set, specifying environment variables that will be available in the build script for this derivation.

Not just environment variables, `env` is passed directly to `stdenv.mkDerivation`, should be called `args`/`attrs` instead, especially to avoid confusion with `mkDerivation`'s `env` attribute.
