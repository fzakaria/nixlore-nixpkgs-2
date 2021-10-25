From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Mon, 25 Oct 2021 08:55:33 +0000
Message-ID: <142758.rc735392945@nixpkgs.nixlore.dev>
In-Reply-To: <142758.rc735174679@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev> <142758.rc735174679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#discussion_r735392945
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/heisenbridge.nix b/nixos/modules/services/misc/heisenbridge.nix
> @@ -0,0 +1,185 @@
> [...]
> +
> +                # Overwrite the registration file with our generated one (the config may have changed since then),
> +                # but keep the tokens
> +                ${pkgs.yq}/bin/yq --slurp \
> +                  '.[0] + (.[1] | {as_token, hs_token})' \
> +                  ${bridgeConfig} \
> +                  ${registrationFile} \
> +                  | ${pkgs.moreutils}/bin/sponge ${registrationFile}

Good catch, thank you! Could this be resolved with `set -e -o pipefail`?
