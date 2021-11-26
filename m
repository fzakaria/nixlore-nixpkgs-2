From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/generic: Fix generic builder lints
Date: Fri, 26 Nov 2021 02:37:25 +0000
Message-ID: <147448.rc757195426@nixpkgs.nixlore.dev>
In-Reply-To: <147448.rc757189118@nixpkgs.nixlore.dev>
References: <147448@nixpkgs.nixlore.dev> <147448.rc757189118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147448#discussion_r757195426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/builder.sh b/pkgs/stdenv/generic/builder.sh
> @@ -17,7 +19,7 @@ mkdir $out
> [...]
>  # in stdenv.
> -mkdir $out/nix-support
> -if [ "$propagatedUserEnvPkgs" ]; then
> -    printf '%s ' $propagatedUserEnvPkgs > $out/nix-support/propagated-user-env-packages
> +mkdir "${out}/nix-support"
> +if [ "${propagatedUserEnvPkgs-}" ]; then
> +    printf '%s ' "$propagatedUserEnvPkgs" > "${out}/nix-support/propagated-user-env-packages"
>  fi

> I don't think we should omit the braces

We don't have any style guide about this. Please avoid changing such opinionated things around. I am pretty sure shellcheck does not warn about those.

> because they are only optional in the presence of certain characters. If the characters after the variable change, that completely changes the semantics of the interpolation.

All the editors I use have syntax highlighting and tell me immediately when such an edge case occurs and I need to add the extra ``{}`` but that happens so rarely that I don't think it justifies adding them as a precaution everywhere. 

> Weird, if I run shellcheck --include=SC2244 pkgs/stdenv/generic/builder.sh I don't see any error about a missing -n. But I agree that's better, so I've added it.

I think you need to pass in ``--enable=avoid-nullary-conditions`` or it needs to be written to ``~/.shellcheckrc``.
