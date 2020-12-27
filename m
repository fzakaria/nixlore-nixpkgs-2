From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add lotide, hitide and service definitions for both
Date: Sun, 27 Dec 2020 14:22:41 +0000
Message-ID: <107505.rc549119148@nixpkgs.nixlore.dev>
In-Reply-To: <107505.rc548543065@nixpkgs.nixlore.dev>
References: <107505@nixpkgs.nixlore.dev> <107505.rc548543065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107505#discussion_r549119148
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lotide.nix b/nixos/modules/services/web-apps/lotide.nix
> @@ -0,0 +1,104 @@
> [...]
> +      '';
> +
> +      example = "/var/lotide/imgs";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.lotide = {

Sure. If `pkgs.lotide` any `.service` files under `$out/lib/systemd/system` and you specify `systemd.packages = [ pkgs.lotide ];` then these `systemd` unit files will be included in your system when built.

Checkout [this](https://github.com/NixOS/nixpkgs/pull/100063/commits/4f5d3794d3348fd7da1c3954ef9ef80d4d382acc) commit where I made use of the upstream `systemd` unit, but then provided a few changes on top of the upstream unit specifically for NixOS.
