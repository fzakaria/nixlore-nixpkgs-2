From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/matrix-synapse: migrate to generators.toYAML and other cleanup
Date: Thu, 05 Aug 2021 20:12:09 +0000
Message-ID: <120260.rc683755947@nixpkgs.nixlore.dev>
In-Reply-To: <120260.patch.aeb092a94eab@nixpkgs.nixlore.dev>
References: <120260@nixpkgs.nixlore.dev> <120260.patch.aeb092a94eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120260#discussion_r683755947
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -7,118 +7,108 @@ let
> [...]
> +    # Push
> +    # Rooms
> +    # Opentracing
> +    # Workers
> +  };
> +
> +  configFile = pkgs.writeText "homeserver.yaml" (
> +    generators.toYAML { } (filterAttrs (_: v: v != null)

Also check out https://github.com/NixOS/nixpkgs/pull/75584, which shows how you can use `pkgs.formats.yaml` for both the type and the generator in one.

And the `filterAttrs` here looks like it only filters top-level `null`'s out, is that intended like this? And is there a problem with leaving in the `null`s?
