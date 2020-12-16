From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] DocBook -> CommonMark
Date: Wed, 16 Dec 2020 21:32:37 +0000
Message-ID: <106845.rc544638055@nixpkgs.nixlore.dev>
In-Reply-To: <106845.rc544511237@nixpkgs.nixlore.dev>
References: <106845@nixpkgs.nixlore.dev> <106845.rc544511237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106845#discussion_r544638055
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.chapter.md b/doc/builders/trivial-builders.chapter.md
> @@ -0,0 +1,52 @@
> [...]
> +This works just like `runCommand`. The only difference is that it also provides a C compiler in `buildCommand`'s environment. To minimize your dependencies, you should only use this if you are sure you will need a C compiler as part of running your command.
> +
> +## `runCommandLocal` {#trivial-builder-runCommandLocal}
> +
> +Variant of `runCommand` that forces the derivation to be built locally, it is not substituted. This is intended for very cheap commands (<1s execution time). It saves on the network roundrip and can speed up a build.
> +
> +    ::: {#special .note}
> +    This sets <link xlink:href="https://nixos.org/nix/manual/#adv-attr-allowSubstitutes">`allowSubstitutes` to `false`</link>, so only use `runCommandLocal` if you are certain the user will always have a builder for the `system` of the derivation. This should be true for most trivial use cases (e.g. just copying some files to a different location or adding symlinks), because there the `system` is usually the same as `builtins.currentSystem`.

It is an external link so the URL needs to be preserved: ``[`allowSubstitutes` to `false`](https://nixos.org/nix/manual/#adv-attr-allowSubstitutes)``,
