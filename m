From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Stdenv setup test
Date: Wed, 18 Aug 2021 15:52:31 +0000
Message-ID: <132490.rc691385915@nixpkgs.nixlore.dev>
In-Reply-To: <132490.rc691145436@nixpkgs.nixlore.dev>
References: <132490@nixpkgs.nixlore.dev> <132490.rc691145436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132490#discussion_r691385915
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/move-docs.sh b/pkgs/build-support/setup-hooks/move-docs.sh
> @@ -6,7 +6,7 @@ preFixupHooks+=(_moveToShare)
>  
>  _moveToShare() {
>      forceShare=${forceShare:=man doc info}
> -    if [ -z "$forceShare" -o -z "$out" ]; then return; fi
> +    if [[ -z "$forceShare" || -z "$out" ]]; then return; fi

You're right here, I've tested everything I could think of, and there is no way (that I could think of) that forceShare could be empty. Let me simplify that condition (I'll do it in the original PR).
