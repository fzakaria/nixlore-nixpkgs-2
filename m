From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Mon, 25 Oct 2021 16:42:58 +0000
Message-ID: <142758.rc735779861@nixpkgs.nixlore.dev>
In-Reply-To: <142758.rc735174679@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev> <142758.rc735174679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#discussion_r735779861
X-GitHub-Login: pennae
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

unfortunately not :( does heisenbridge modify the registration file after it was generated? if it doesn't you could keep the initially generated file for the tokens, then generate it on every service start to include the bridge config. that would probably solve both issues.
