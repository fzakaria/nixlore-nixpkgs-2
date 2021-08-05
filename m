From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/matrix-synapse: migrate to generators.toYAML and other cleanup
Date: Thu, 05 Aug 2021 18:58:29 +0000
Message-ID: <120260.rc683712535@nixpkgs.nixlore.dev>
In-Reply-To: <120260.patch.aeb092a94eab@nixpkgs.nixlore.dev>
References: <120260@nixpkgs.nixlore.dev> <120260.patch.aeb092a94eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120260#discussion_r683712535
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -7,118 +7,108 @@ let
> [...]
> +    # Rooms
> +    # Opentracing
> +    # Workers
> +  };
> +
> +  configFile = pkgs.writeText "homeserver.yaml" (
> +    generators.toYAML { } (filterAttrs (_: v: v != null)
> +      (fold recursiveUpdate { } [ yamlConfig cfg.settings ])));

Instead of doing this, set the defaults in the `config` section by assigning to `services.matrix-synapse` directly with `mkDefault`'s. Check out https://nixos.org/manual/nixos/stable/index.html#ex-settings-nix-representable for an example.
