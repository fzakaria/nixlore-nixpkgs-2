From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/builders/trivial-builders: improvements
Date: Thu, 17 Aug 2023 13:21:43 +0000
Message-ID: <249721.rc1297214590@nixpkgs.nixlore.dev>
In-Reply-To: <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
References: <249721@nixpkgs.nixlore.dev> <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249721#discussion_r1297214590
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.chapter.md b/doc/builders/trivial-builders.chapter.md
> @@ -31,34 +46,53 @@ An example of using `runCommand` is provided below.
> [...]
> -Variant of `runCommand` that forces the derivation to be built locally, it is not substituted. This is intended for very cheap commands (<1s execution time). It saves on the network round-trip and can speed up a build.
> +A variant of `runCommand` that ensures the derivation is built locally instead of substituting a remote build.
> +It can save time and speed up a larger collection of builds by avoiding the network round-trip to check if a remote substitution is available.
> +However, it is only intended for very cheap commands (<1s execution time).
> 
>  ::: {.note}
> -This sets [`allowSubstitutes` to `false`](https://nixos.org/nix/manual/#adv-attr-allowSubstitutes), so only use `runCommandLocal` if you are certain the user will always have a builder for the `system` of the derivation. This should be true for most trivial use cases (e.g., just copying some files to a different location or adding symlinks) because there the `system` is usually the same as `builtins.currentSystem`.
> +This sets `allowSubstitutes` to `false`.

Could link to Nix manual
