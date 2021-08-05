From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/matrix-synapse: migrate to generators.toYAML and other cleanup
Date: Thu, 05 Aug 2021 19:44:23 +0000
Message-ID: <120260.rc683739918@nixpkgs.nixlore.dev>
In-Reply-To: <120260.rc683712535@nixpkgs.nixlore.dev>
References: <120260@nixpkgs.nixlore.dev> <120260.rc683712535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120260#discussion_r683739918
X-GitHub-Login: sumnerevans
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

I don't think I understand what you mean. I don't think I am setting any defaults here... it's just collapsing all of the individual options that already exist on the module into a single attrset so that it can be converted to YAML.
