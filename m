From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sage: 9.3rc4 -> 9.3
Date: Tue, 11 May 2021 20:04:56 +0000
Message-ID: <122592.rc630502926@nixpkgs.nixlore.dev>
In-Reply-To: <122592.rc630455660@nixpkgs.nixlore.dev>
References: <122592@nixpkgs.nixlore.dev> <122592.rc630455660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122592#discussion_r630502926
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sage-src.nix b/pkgs/applications/science/math/sage/sage-src.nix
> @@ -78,6 +78,20 @@ stdenv.mkDerivation rec {
> [...]
> +    # instead of a single diff, and some commits from the pari update
> +    # branch are already in 9.3.rc5 (auto-resolvable merge conflicts).
> +    #
> +    # TODO: this patch is from 2021-04-21, check for changes once the
> +    # upstream ticket is merged.
> +    (fetchpatch {
> +      name = "pari-2.13.1.patch";
> +      url = "https://github.com/sagemath/sagetrac-mirror/compare/c27d4d6803d04a0f25377caa59de530060529c7a...558b5e820c169b616477f8a2e0eac47f07e41b91.diff";

To be clear, what GitHub gives us is the ability to choose between 

* `compare/commit1..commit2.patch`, which returns a "non-squashed" version of the commits that happened from `common_ancestor(commit1, commit2)` to `commit2`;
* `compare/commit1..commit2.diff`, which is just a diff between the two branches. 

`fetchSageDiff` only offers the first possibility.
