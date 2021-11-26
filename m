From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/generic: Fix generic builder lints
Date: Fri, 26 Nov 2021 02:11:38 +0000
Message-ID: <147448.rc757189118@nixpkgs.nixlore.dev>
In-Reply-To: <147448.patch.e1b138da7f90@nixpkgs.nixlore.dev>
References: <147448@nixpkgs.nixlore.dev> <147448.patch.e1b138da7f90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147448#discussion_r757189118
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

```suggestion
mkdir "$out/nix-support"
if [ -n "${propagatedUserEnvPkgs-}" ]; then
    printf '%s ' "$propagatedUserEnvPkgs" > "$out/nix-support/propagated-user-env-packages"
fi
```

I think we should try to make as little diff as possible. From my impression most shell scripts omit the optional brackets around the dollar sign and I personally think we should continue to do that. I also think it makes the code easier to understand in most situations by having less special characters to interpret.

---

The -n suggestion comes from https://github.com/koalaman/shellcheck/wiki/SC2244 which is disabled by default. I have it enabled in my setup and think it would be quite nice to follow.
