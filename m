From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Fri, 18 Aug 2023 12:48:43 +0000
Message-ID: <221318.rc1298413677@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1279707843@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1279707843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1298413677
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -151,10 +169,53 @@ in {
> [...]
> +          `''${config.services.matrix-synapse.package}/bin/synapse_worker` and
> +          no additional PYTHONPATH needs to be specified for extras or plugins configured
> +          via `services.matrix-synapse`.
> +
> +          However, this means that this option is supposed to be only declared
> +          by the `services.matrix-synapse` module itself and is thus read-only.
> +          In order to modify `matrix-synapse` itself, use an overlay to override
> +          `pkgs.matrix-synapse-unwrapped`.

> This is rather weird and unaligned with most other modules

This `package`-option isn't even standardized to my knowledge and in that case I considered the ability to access the "final" synapse package trivially more important than having _another_ override mechanism.

> Also stacking overlays is more computetional expensive than another option and it breaks people's configs which have overwritten the package in the past.

Do you have any numbers on that? I'm somewhat skeptical about this claim (and haven't seen any benchmark/blogpost/?) on that topic because of Nix's lazy nature the fixpoint computation shouldn't be too expensive. Or is this a direct comparison to `package`?

Also, overlays make it at least possible to combine several changes to a single package on evaluation (i.e. >1 overlay). When you try to do this with `package =`, then it can't be merged by `types.package`.
