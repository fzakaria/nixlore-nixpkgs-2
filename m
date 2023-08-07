From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: remove suggestion about the order of arguments
Date: Mon, 07 Aug 2023 14:00:53 +0000
Message-ID: <247424.rc1285909601@nixpkgs.nixlore.dev>
In-Reply-To: <247424.rc1285873273@nixpkgs.nixlore.dev>
References: <247424@nixpkgs.nixlore.dev> <247424.rc1285873273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247424#discussion_r1285909601
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -196,7 +196,20 @@
> [...]
> +  6. options (e.g. `extraModules`);
> +  7. Boolean flags (e.g. `enableSDL`);
> +  8. `buildPackages`;
> +  9. Darwin-related arguments (e.g. `darwin`, `IOKit`, `Metal`).
> +
> +  Each item is optional, in the sense it should not be included when not needed (e.g. if there is no need for `buildPackages`, then it should not be included).
> +
> +  Inside each item of the hierarchy above, the arguments should be in "ASCIIbetical" order, (e.g. `SDL` comes before `Xaw3d`, that comes before `alsa-lib`, that comes before `assemblyscript`).

I argument is easier to understand and follow.

Obviously, for the Nix evaluator the order of elements in a set does not matter. Then the only benefit to argue is that it should be easier to human beings.

On a hand, it is easy to make a mental model of such organization: some terms (lib, stdenv etc.) are fixed by themselves, and the others are grouped in a order of importance: builders, fetchers, dependencies, control flags/options, and the Darwin.

The ASCIIbetical is because it's the default of `sort-lines` in Emacs :)

This hierarchical style

- is easier to reason about when compared to an "order of appearance".
- it is easier to verify via automated tooling (and human tooling too, for that matter): the order of a set is a local thing, whereas order of appearance is a global thing.
