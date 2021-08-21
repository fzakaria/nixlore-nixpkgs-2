From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve/fix "nix-prefetch-git --fetch-lfs"
Date: Sat, 21 Aug 2021 17:58:05 +0000
Message-ID: <134122.rc693383296@nixpkgs.nixlore.dev>
In-Reply-To: <134122.rc693382526@nixpkgs.nixlore.dev>
References: <134122@nixpkgs.nixlore.dev> <134122.rc693382526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134122#discussion_r693383296
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -300,7 +300,9 @@ clone_user_rev() {
>      local rev="${3:-HEAD}"
>  
>      if [ -n "$fetchLFS" ]; then
> -        HOME=$TMPDIR
> +        tmpHomePath="$(mktemp -d "${TMPDIR:-/tmp}/nix-prefetch-git-tmp-home-XXXXXXXX")"
> +        exit_handlers+=(remove_tmpHomePath)

IMHO, doing changes like that is orthogonal to this patch series. Other places use exit_handlers like that.
