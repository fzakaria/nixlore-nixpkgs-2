From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xonotic: init
Date: Sat, 26 Sep 2020 12:08:42 +0000
Message-ID: <98739.rc495450474@nixpkgs.nixlore.dev>
In-Reply-To: <98739.patch.0efec09375ae@nixpkgs.nixlore.dev>
References: <98739@nixpkgs.nixlore.dev> <98739.patch.0efec09375ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98739#discussion_r495450474
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/xonotic.nix b/nixos/modules/services/games/xonotic.nix
> @@ -0,0 +1,130 @@
> [...]
> +      preStart = mkOption {
> +        type = types.lines;
> +        description = "command to execute before starting xonotic";
> +        example = "ln -s ${./warfare.pk3} ./data/maps"; # TODO: validate on how to install a map
> +        default = "";
> +      };
> +
> +      openFirewall = (mkEnableOption "open udp port for xonotic") // { default = true; };

We have a rule against opening firewall holes without explicit consent from the sysadmin.
