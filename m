From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/matrix-synapse: migrate to generators.toYAML and other cleanup
Date: Thu, 05 Aug 2021 20:08:28 +0000
Message-ID: <120260.rc683753826@nixpkgs.nixlore.dev>
In-Reply-To: <120260.rc683712535@nixpkgs.nixlore.dev>
References: <120260@nixpkgs.nixlore.dev> <120260.rc683712535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120260#discussion_r683753826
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

Oh right. Still should be done this way though. E.g. see the how the ZNC module provides support for legacy options (ignore the `mkOverride 900` bit): https://github.com/NixOS/nixpkgs/blob/7de613db995c79685c216524b8b6f73a2521dc46/nixos/modules/services/networking/znc/options.nix#L231-L261

The reason it should be done this way is because otherwise if other modules try to access `config.services.matrix-synapse.settings`, they won't have the full view of the set options, but rather only a partial one that doesn't include the ones from `yamlConfig` here. And in general `recursiveUpdate` should be avoided in modules, because the module system already supports merging by itself, and a much better version of it.
