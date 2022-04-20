From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/create_ap: add module
Date: Wed, 20 Apr 2022 12:43:10 +0000
Message-ID: <168510.rc854088261@nixpkgs.nixlore.dev>
In-Reply-To: <168510.rc853997289@nixpkgs.nixlore.dev>
References: <168510@nixpkgs.nixlore.dev> <168510.rc853997289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168510#discussion_r854088261
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/create_ap.nix b/nixos/modules/services/networking/create_ap.nix
> @@ -0,0 +1,49 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    systemd = {
> +      packages = [ pkgs.linux-wifi-hotspot ];

I wanted to still relay on the upstream system file in case something gets added there etc. Also it contains description and an `After` argument etc. https://github.com/lakinduakash/linux-wifi-hotspot/blob/master/src/scripts/create_ap.service
