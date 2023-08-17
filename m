From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/builders/trivial-builders: improvements
Date: Thu, 17 Aug 2023 13:46:01 +0000
Message-ID: <249721.rc1297247776@nixpkgs.nixlore.dev>
In-Reply-To: <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
References: <249721@nixpkgs.nixlore.dev> <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249721#discussion_r1297247776
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.chapter.md b/doc/builders/trivial-builders.chapter.md
> @@ -67,99 +101,178 @@ writeTextFile {
> [...]
> -was handled by `writeShellApplication`. Moreover, the script is being checked with `shellcheck` for more strict
> -validation.
> -
>  ## `symlinkJoin` {#trivial-builder-symlinkJoin}
> 
> -This can be used to put many derivations into the same directory structure. It works by creating a new derivation and adding symlinks to each of the paths listed. It expects two arguments, `name`, and `paths`. `name` is the name used in the Nix store path for the created derivation. `paths` is a list of paths that will be symlinked. These paths can be to Nix store derivations or any other subdirectory contained within.
> +This function can be used to merge the directory structure of several derivations into one.
> +It works by creating a new derivation and adding symbolic links to each of the paths provided.

Needs a bit of work, it's specifically files of the paths, but cutting off early when there's only one path for a directory.
