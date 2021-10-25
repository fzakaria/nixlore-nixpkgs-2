From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Mon, 25 Oct 2021 21:48:30 +0000
Message-ID: <142758.rc735991823@nixpkgs.nixlore.dev>
In-Reply-To: <142758.rc735174679@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev> <142758.rc735174679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#discussion_r735991823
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

what i meant is generating a registrationFile on first startup as now, then merge it with bridgeConfig into a different runtimeRegistrationFile (if heisenbridge doesn't change it any more after generation, otherwise it's infeasible). if that's not possible then yes, merging into a new file and moving the new file over the old one would be better.

(sponge *does* support doing this if its argument path and TMPDIR are on the same mount point, but at that point of messing with the environment it feels clearer to just do the mv in the script)
