From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.acme: 1.5.0-patched -> 2.5.2
Date: Thu, 03 Jun 2021 06:17:26 +0000
Message-ID: <125467.rc644513853@nixpkgs.nixlore.dev>
In-Reply-To: <125467.patch.7a6ecf8e8938@nixpkgs.nixlore.dev>
References: <125467@nixpkgs.nixlore.dev> <125467.patch.7a6ecf8e8938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125467#discussion_r644513853
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -46,10 +47,12 @@ let
> [...]
> -        substituteInPlace main.go --replace terraform-providers/terraform-provider-acme getstackhead/terraform-provider-acme
> -      '';
> +      patches = attrs.patches or [ ] ++ [
> +        (fetchpatch {
> +          url = "https://github.com/vancluever/terraform-provider-acme/commit/a5834747aebc3677225c68a08ef784cfd7b35e6c.patch";
> +          sha256 = "091484whrpq6ykpgpndc8kc9cbvd9wwr0b51m1yxp31750lydp8m";
> +        })
> +      ];

I've replaced this with a patch so that it will fail to apply once a 2.5 or whatever is released, at which point it can be safely removed.
