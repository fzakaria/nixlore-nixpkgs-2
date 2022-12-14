From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: add package option
Date: Wed, 14 Dec 2022 02:20:14 +0000
Message-ID: <205895.rc1047944662@nixpkgs.nixlore.dev>
In-Reply-To: <205895.patch.a96172348e95@nixpkgs.nixlore.dev>
References: <205895@nixpkgs.nixlore.dev> <205895.patch.a96172348e95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205895#discussion_r1047944662
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -174,6 +174,15 @@ in
> [...]
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.transmission;
> +        defaultText = literalExpression "pkgs.transmission";
> +        description = lib.mdDoc ''
> +          The Transmission package to use.
> +        '';
> +      };

```suggestion
      package = mkPackageOption pkgs "transmission" {};
```
