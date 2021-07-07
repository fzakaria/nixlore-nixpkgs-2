From: "andychu" <andychu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 07 Jul 2021 06:12:28 +0000
Message-ID: <127736.rc665071344@nixpkgs.nixlore.dev>
In-Reply-To: <127736.patch.b39d47963152@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.patch.b39d47963152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r665071344
X-GitHub-Login: andychu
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

BTW this can be `${vars[hostOffset + 1]}`, because whatever is within `${a[i]}` is parsed like arithemetic.  Maybe that is too subtle for some but I'm used to it.

(Also now I notice the naming style is sometimes `camelCase` and sometimes `role_host`)

I guess it is pretty confusing because below you there is some "lazy evaluation" with `${varVar}[  $(( expr )) ]`, which indeed does need `$(( ))`, because it's constructing a string to be evaluated later.  This code is very confusing :)
