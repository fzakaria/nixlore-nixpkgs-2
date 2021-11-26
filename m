From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/generic: Fix generic builder lints
Date: Fri, 26 Nov 2021 02:27:48 +0000
Message-ID: <147448.rc757193033@nixpkgs.nixlore.dev>
In-Reply-To: <147448.rc757189118@nixpkgs.nixlore.dev>
References: <147448@nixpkgs.nixlore.dev> <147448.rc757189118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147448#discussion_r757193033
X-GitHub-Login: l0b0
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

I don't think we should omit the braces, because they are only optional in the presence of certain characters. If the characters after the variable change, that completely changes the semantics of the interpolation.

Weird, if I run `shellcheck --include=SC2244 pkgs/stdenv/generic/builder.sh` I don't see any error about a missing `-n`. But I agree that's better, so I've added it.
