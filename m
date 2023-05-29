From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup.sh: Allow `NIX_ATTRS_{JSON,SH}_FILE` to be set correctly by Nix
Date: Mon, 29 May 2023 21:14:43 +0000
Message-ID: <214937.rc1209559531@nixpkgs.nixlore.dev>
In-Reply-To: <214937.rc1178101895@nixpkgs.nixlore.dev>
References: <214937@nixpkgs.nixlore.dev> <214937.rc1178101895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214937#discussion_r1209559531
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -28,10 +28,16 @@ if [ -n "$__structuredAttrs" ]; then
> [...]
> -    # https://github.com/NixOS/nix/issues/6736
> -    export NIX_ATTRS_JSON_FILE="$NIX_BUILD_TOP/.attrs.json"
> -    export NIX_ATTRS_SH_FILE="$NIX_BUILD_TOP/.attrs.sh"
> +
> +    # $NIX_ATTRS_JSON_FILE pointed to the wrong location in sandbox
> +    # https://github.com/NixOS/nix/issues/6736; please keep around until the
> +    # fix reaches *every patch version* that's >= lib/minver.nix
> +    if ! [[ -e "$NIX_ATTRS_JSON_FILE" ]]; then

https://github.com/NixOS/nixpkgs/pull/234883 should fix that.
