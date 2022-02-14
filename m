From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Mon, 14 Feb 2022 19:27:53 +0000
Message-ID: <158605.rc806170739@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc806127733@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc806127733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r806170739
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -176,548 +169,497 @@ in {
> [...]
> +            turn_shared_secret = mkOption {
> +              type = types.str;
> +              default = "";
> +              example = literalExpression ''
> +                config.services.coturn.static-auth-secret
> +              '';
> +              description = ''
> +                The shared secret used to compute passwords for the TURN server.

I agree this module needs far better secret handling, and as an immediate step I'll add the same comment I added elsewhere. That should be sufficient for this time round.

In later PRs we could substitute parts of the configuration with values read from files (e.g. using yq) to create a final configuration in prestart.
