From: "andychu" <andychu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 07 Jul 2021 06:05:20 +0000
Message-ID: <127736.rc665068267@nixpkgs.nixlore.dev>
In-Reply-To: <127736.patch.d322ae5ac29f@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.patch.d322ae5ac29f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r665068267
X-GitHub-Login: andychu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/setup-hook.sh b/pkgs/build-support/bintools-wrapper/setup-hook.sh
> @@ -14,7 +15,9 @@ bintoolsWrapper_addLDVars () {
>      getHostRoleEnvHook
>  
>      if [[ -d "$1/lib64" && ! -L "$1/lib64" ]]; then
> -        export NIX_LDFLAGS${role_post}+=" -L$1/lib64"
> +        varName=NIX_LDFLAGS${role_post}

I would add `local varName` so it doesn't "leak".  Also it seems like the style is `local var_name`, e.g. akin to `role_post` ?

It took me awhile to figure this code out but I get what it's doing now... it is indeed very dynamic.

I think `export "$var_name"` is sufficient?
