From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sage: 9.3rc4 -> 9.3
Date: Tue, 11 May 2021 20:57:29 +0000
Message-ID: <122592.rc630535819@nixpkgs.nixlore.dev>
In-Reply-To: <122592.rc630455660@nixpkgs.nixlore.dev>
References: <122592@nixpkgs.nixlore.dev> <122592.rc630455660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122592#discussion_r630535819
X-GitHub-Login: timokau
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

> But using `sagemath/sagetrac-mirror` would be undesirable because the tags aren't synchronized properly there (the most recent tag now is `9.3beta2`).

You are right, that would be inconvenient. I didn't know that. Thanks for clarifying.
