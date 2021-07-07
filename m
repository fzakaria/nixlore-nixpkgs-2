From: "andychu" <andychu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 07 Jul 2021 06:15:43 +0000
Message-ID: <127736.rc665072870@nixpkgs.nixlore.dev>
In-Reply-To: <127736.patch.b39d47963152@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.patch.b39d47963152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r665072870
X-GitHub-Login: andychu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -530,15 +538,14 @@ _activatePkgs
> [...]
> -    local -i depHostOffset depTargetOffset
> -    local pkg
> +    local depHostOffset depTargetOffset pkg
>  
>      for depHostOffset in "${allPlatOffsets[@]}"; do
> -        local hookVar="${pkgHookVarVars[$depHostOffset + 1]}"
> -        local pkgsVar="${pkgAccumVarVars[$depHostOffset + 1]}"
> +        local hookVar="${pkgHookVarVars[$(( depHostOffset + 1 ))]}"

ditto here and throughout, $(( )) is optional in a bash/ksh array subscript
