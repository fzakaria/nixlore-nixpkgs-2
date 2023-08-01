From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Tue, 01 Aug 2023 17:36:38 +0000
Message-ID: <221318.rc1280951774@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1279707843@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1279707843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1280951774
X-GitHub-Login: Ralith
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

Writing an overlay feels like a lot more work than setting an option. I don't feel too strongly, though, since I don't see myself ever needing this, short of manually deploying a hotfix or something.
