From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] twingate: init at 1.0.60
Date: Thu, 03 Nov 2022 22:12:46 +0000
Message-ID: <144455.rc1013442176@nixpkgs.nixlore.dev>
In-Reply-To: <144455.patch.acf17b3b4b2d@nixpkgs.nixlore.dev>
References: <144455@nixpkgs.nixlore.dev> <144455.patch.acf17b3b4b2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144455#discussion_r1013442176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/twingate.nix b/nixos/modules/services/networking/twingate.nix
> @@ -0,0 +1,28 @@
> [...]
> +  options.services.twingate = {
> +    enable = mkEnableOption (lib.mdDoc "Twingate Client daemon");
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    networking.firewall.checkReversePath = lib.mkDefault false;
> +    networking.networkmanager.enable = true;

This needs a proper assertion. You can enable networkd and networkmanager but if done incorrect it can break your networking setup and I wouldn't expect that twingate turns on networkmanager.
