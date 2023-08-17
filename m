From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/builders/trivial-builders: improvements
Date: Thu, 17 Aug 2023 13:49:45 +0000
Message-ID: <249721.rc1297252734@nixpkgs.nixlore.dev>
In-Reply-To: <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
References: <249721@nixpkgs.nixlore.dev> <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249721#discussion_r1297252734
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.chapter.md b/doc/builders/trivial-builders.chapter.md
> @@ -67,99 +101,178 @@ writeTextFile {
> [...]
> +This function can be used to merge the directory structure of several derivations into one.
> +It works by creating a new derivation and adding symbolic links to each of the paths provided.
> +
> +It accepts one argument as an attribute set containing the following names:
> +
> +* `name` is the name that Nix will append to the store path in the same way that `stdenv.mkDerivation` uses its `name` attribute.
> +* `paths` is a list of paths to merge.
> +  They can be paths to Nix store derivations or any other subdirectory contained within.

All values that can be coerced to strings (`isString...`) pointing to paths. Maybe https://nixos.org/manual/nixpkgs/stable/#function-library-lib.strings.isStringLike, needs a bit of work.
