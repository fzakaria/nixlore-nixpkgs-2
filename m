From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/matrix-synapse: migrate to generators.toYAML and other cleanup
Date: Sat, 24 Apr 2021 06:58:09 +0000
Message-ID: <120260.rc619601346@nixpkgs.nixlore.dev>
In-Reply-To: <120260.patch.aeb092a94eab@nixpkgs.nixlore.dev>
References: <120260@nixpkgs.nixlore.dev> <120260.patch.aeb092a94eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120260#discussion_r619601346
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -7,116 +7,119 @@ let
> [...]
> +    # Rooms
> +    # Opentracing
> +    # Workers
> +  };
> +
> +  configFile = pkgs.writeText "homeserver.yaml" (
> +    generators.toYAML { } (filterAttrs (_: v: v != null)
> +      (mkMerge [ yamlConfig cfg.settings ])));

This merge doesn't work because it's within a `filterAttrs` and inside the generator. If anyone has an idea of how to make this actually merge, please let me know.

Right now, the config file that is generated looks like:
```
{"_type":merge",contents:[{...},{}]}
```
