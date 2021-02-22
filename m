From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: try to shallow fetch commits when supported
Date: Mon, 22 Feb 2021 01:33:46 +0000
Message-ID: <113934.rc579903686@nixpkgs.nixlore.dev>
In-Reply-To: <113934.patch.91ca97c0349c@nixpkgs.nixlore.dev>
References: <113934@nixpkgs.nixlore.dev> <113934.patch.91ca97c0349c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113934#discussion_r579903686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -148,7 +148,17 @@ checkout_hash(){
> [...]
> +        # Try to shallow fetch specific hash if it doesn't exist in any ref.
> +        # For example, if a ref was force-pushed but the server still exposes the old hash.
> +        clean_git fetch ${builder:+--progress} --depth 1 origin "$hash" 2> /dev/null
> +    else
> +        # Try to shallow fetch specific hash if server supports uploadpack.allowReachableSha1InWant.
> +        # Fallback to full fetch on failure.
> +        clean_git fetch ${builder:+--progress} --depth 1 origin "$hash" 2> /dev/null ||
> +        clean_git fetch -t ${builder:+--progress} origin || return 1

Are you missing a ``\`` here or is the first ``||`` to much? Also I think we want to add ``(...)``` here to make it clearer what happens if one fails and one succeeds.
