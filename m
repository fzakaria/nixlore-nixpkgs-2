From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/generic: Fix generic builder lints
Date: Fri, 26 Nov 2021 02:52:20 +0000
Message-ID: <147448.rc757199334@nixpkgs.nixlore.dev>
In-Reply-To: <147448.rc757189118@nixpkgs.nixlore.dev>
References: <147448@nixpkgs.nixlore.dev> <147448.rc757189118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147448#discussion_r757199334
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

I'd be interested to see what other community members say about this syntax. I wouldn't be surprised if others use editors without syntax highlighting, or with broken syntax highlighting. I've yet to see a single IDE which highlights advanced Bash syntax properly, so I tend to err on the side of "let's make bugs as glaringly obvious as possible."
