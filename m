From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add networking.services overrides for /etc/services
Date: Wed, 30 Aug 2023 10:03:11 +0000
Message-ID: <252308.rc1310023329@nixpkgs.nixlore.dev>
In-Reply-To: <252308.rc1309987404@nixpkgs.nixlore.dev>
References: <252308@nixpkgs.nixlore.dev> <252308.rc1309987404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252308#discussion_r1310023329
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -11,6 +11,28 @@ let
> [...]
> +      overrides = lib.pipe cfg.services [
> +        (lib.attrsets.mapAttrsToList (name:
> +          { port, protocols, aliases }:
> +          (map (proto: "${name} ${toString port}/${proto} ${toString aliases}")
> +            protocols)))
> +        lib.lists.flatten
> +        lib.strings.concatLines
> +      ];

It only iterates over the services entries that you have set in your configuration, which right now is zero.
