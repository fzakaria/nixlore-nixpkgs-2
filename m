From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve/fix "nix-prefetch-git --fetch-lfs"
Date: Thu, 26 Aug 2021 18:58:55 +0000
Message-ID: <134122.rc696900675@nixpkgs.nixlore.dev>
In-Reply-To: <134122.rc693382474@nixpkgs.nixlore.dev>
References: <134122@nixpkgs.nixlore.dev> <134122.rc693382474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134122#discussion_r696900675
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

A wrong one? I don't see how the current use is wrong. But OK, I updated it to use the `mktemp -p` flag to be able to drop `${TMPDIR:-/tmp}`, but still get the directory created in /tmp. EDIT: mkdir -> mktemp typo.
