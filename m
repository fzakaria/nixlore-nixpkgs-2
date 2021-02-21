From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: try to shallow fetch commits when supported
Date: Sun, 21 Feb 2021 18:07:54 +0000
Message-ID: <113934.rc579843291@nixpkgs.nixlore.dev>
In-Reply-To: <113934.rc579842589@nixpkgs.nixlore.dev>
References: <113934@nixpkgs.nixlore.dev> <113934.rc579842589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113934#discussion_r579843291
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -148,7 +148,17 @@ checkout_hash(){
> [...]
>      fi
>  
> -    clean_git fetch -t ${builder:+--progress} origin || return 1
> +    if [[ -n "$deepClone" ]]; then
> +        clean_git fetch -t ${builder:+--progress} origin || return 1
> +        # Try to shallow fetch specific hash if it doesn't exist in any ref.
> +        # For example, if a ref was force-pushed but the server still exposes the old hash.
> +        clean_git fetch ${builder:+--progress} --depth 1 origin "$hash" 2> /dev/null

If it doesn't, it would probably be better to update `make_deterministic_repo` so it does. A regular git clone would be able to fetch these commits, so nix-prefetch-git should also be able to fetch them without failing.
