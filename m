From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve/fix "nix-prefetch-git --fetch-lfs"
Date: Sat, 21 Aug 2021 18:10:53 +0000
Message-ID: <134122.rc693384512@nixpkgs.nixlore.dev>
In-Reply-To: <134122.rc693382474@nixpkgs.nixlore.dev>
References: <134122@nixpkgs.nixlore.dev> <134122.rc693382474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134122#discussion_r693384512
X-GitHub-Login: SuperSandro2000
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

You are right but that reveals that yo use mktemp wrong here.

```suggestion
        tmpHomePath="$(mktemp -d nix-prefetch-git-tmp-home-XXXXXXXX)"
```
or this
```suggestion
        tmpHomePath="$(mktemp -d)"
```
is the correct syntax
