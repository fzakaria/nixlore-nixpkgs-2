From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 07 Jul 2021 09:58:28 +0000
Message-ID: <127736.rc665225812@nixpkgs.nixlore.dev>
In-Reply-To: <127736.rc665071344@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.rc665071344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r665225812
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -341,27 +351,24 @@ declare -a allPlatOffsets=(-1 0 1)
> [...]
> 
>      # Sanity check
> -    (( "$hostOffset" <= "$targetOffset" )) || exit -1
> +    (( "$hostOffset" <= "$targetOffset" )) || exit 1
> 
> -    local varVar="${pkgAccumVarVars[$hostOffset + 1]}"
> -    local varRef="$varVar[\$targetOffset - \$hostOffset]"
> +    local varVar="${pkgAccumVarVars[$(( hostOffset + 1 ))]}"

I don't like these references that much, but it seems that logic is in various places, I'm still trying to find a "better" solution, but I have to be able to understand the code holistically and I'm not there.
