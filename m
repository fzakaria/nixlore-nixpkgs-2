From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sage: 9.3rc4 -> 9.3
Date: Tue, 11 May 2021 19:46:58 +0000
Message-ID: <122592.rc630474252@nixpkgs.nixlore.dev>
In-Reply-To: <122592.rc630455660@nixpkgs.nixlore.dev>
References: <122592@nixpkgs.nixlore.dev> <122592.rc630455660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122592#discussion_r630474252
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

I think all patches have `develop` as their immediate parent once merged to Sage main, and in the process of merging such conflicts get resolved. Therefore, the problem described above only affects unmerged Trac branches. `sagemath/sage` does not contain trac branches, so we wouldn't see any change in using GitHub unless we also migrated to `sagemath/sagetrac-mirror`. But using `sagemath/sagetrac-mirror` would be undesirable because the tags aren't synchronized properly there (the most recent tag now is `9.3beta2`).

Let me know if I should still switch to GitHub given that, I might be missing something.
