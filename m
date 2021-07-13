From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/kea: init
Date: Tue, 13 Jul 2021 23:31:40 +0000
Message-ID: <129980.rc669176489@nixpkgs.nixlore.dev>
In-Reply-To: <129980.patch.caf70ceed4f6@nixpkgs.nixlore.dev>
References: <129980@nixpkgs.nixlore.dev> <129980.patch.caf70ceed4f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129980#discussion_r669176489
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kea.nix b/nixos/modules/services/networking/kea.nix
> @@ -0,0 +1,361 @@
> [...]
> +    };
> +  })
> +
> +  (mkIf cfg.dhcp4.enable {
> +
> +    environment.etc."kea/dhcp4-server.conf".source = dhcp4Config;
> +
> +    systemd.services.kea-dhcp4-server = mkIf cfg.dhcp4.enable {

This mkIf seems redundant
