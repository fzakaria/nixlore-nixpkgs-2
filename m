From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv/cross-compilation: convert to markdown
Date: Thu, 03 Dec 2020 04:47:12 +0000
Message-ID: <105364.rc534665409@nixpkgs.nixlore.dev>
In-Reply-To: <105364.patch.71a7249a483d@nixpkgs.nixlore.dev>
References: <105364@nixpkgs.nixlore.dev> <105364.patch.71a7249a483d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105364#discussion_r534665409
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -0,0 +1,167 @@
> [...]
> +If one imagines the saturating self references at the end being replaced with infinite stages, and then overlays those platform triples, one ends up with the infinite tuple:
> +```
> +(native..., native, native, native, foreign, foreign, foreign...)
> +```
> +On can then imagine any sequence of platforms such that there are bootstrap stages with their 3 platforms determined by "sliding a window" that is the 3 tuple through the sequence. This was the original model for bootstrapping. Without a target platform (assume a better world where all compilers are multi-target and all standard libraries are built in their own derivation), this is sufficient. Conversely if one wishes to cross compile "faster", with a "Canadian Cross" bootstraping stage where `build != host != target`, more bootstrapping stages are needed since no sliding window providess the pesky `pkgsBuildTarget` package set since it skips the Canadian cross stage's "host".
> +
> +
> +It is much better to refer to `buildPackages` than `targetPackages`, or more broadly package sets that do not mention "target". There are three reasons for this.

This used to be a note section extending down to the next note.
