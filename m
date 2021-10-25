From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Mon, 25 Oct 2021 21:24:34 +0000
Message-ID: <142758.rc735978840@nixpkgs.nixlore.dev>
In-Reply-To: <142758.rc735174679@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev> <142758.rc735174679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#discussion_r735978840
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

I don't understand your proposal. Isn't it what we already do?

As an alternative proposal, I could do a backup before that command and then delete it after it succeeds. (But then, I could probably simplify this to a simple `mv` by removing the `sponge` …)
