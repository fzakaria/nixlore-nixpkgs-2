From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/builders/trivial-builders: improvements
Date: Thu, 17 Aug 2023 13:23:04 +0000
Message-ID: <249721.rc1297216347@nixpkgs.nixlore.dev>
In-Reply-To: <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
References: <249721@nixpkgs.nixlore.dev> <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249721#discussion_r1297216347
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.chapter.md b/doc/builders/trivial-builders.chapter.md
> @@ -31,34 +46,53 @@ An example of using `runCommand` is provided below.
> [...]
> +However, it is only intended for very cheap commands (<1s execution time).
> 
>  ::: {.note}
> -This sets [`allowSubstitutes` to `false`](https://nixos.org/nix/manual/#adv-attr-allowSubstitutes), so only use `runCommandLocal` if you are certain the user will always have a builder for the `system` of the derivation. This should be true for most trivial use cases (e.g., just copying some files to a different location or adding symlinks) because there the `system` is usually the same as `builtins.currentSystem`.
> +This sets `allowSubstitutes` to `false`.
> +Only use `runCommandLocal` if you are certain the user will always have a builder for the `system` of the derivation.
> +This should be true for most trivial use cases (e.g., just copying some files to a different location or adding symlinks)
> +because there the `system` is usually the same as `builtins.currentSystem`.

Let's link to https://nixos.org/manual/nix/stable/command-ref/conf-file.html?highlight=nix.conf#conf-system instead, documents what this is
