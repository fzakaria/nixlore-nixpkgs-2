From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add networking.services overrides for /etc/services
Date: Wed, 30 Aug 2023 10:07:53 +0000
Message-ID: <252308.rc1310028876@nixpkgs.nixlore.dev>
In-Reply-To: <252308.rc1309988682@nixpkgs.nixlore.dev>
References: <252308@nixpkgs.nixlore.dev> <252308.rc1309988682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252308#discussion_r1310028876
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -11,6 +11,28 @@ let
> [...]
> +          { port, protocols, aliases }:
> +          (map (proto: "${name} ${toString port}/${proto} ${toString aliases}")
> +            protocols)))
> +        lib.lists.flatten
> +        lib.strings.concatLines
> +      ];
> +      deletions =
> +        map (name: "-e '/^${name} .*/d'") (builtins.attrNames cfg.services);

This deletes entries in the default file if they would clash with the name in the new services. I think `/etc/services` is abandonware so we don't have to worry about dropping stuff from it.
