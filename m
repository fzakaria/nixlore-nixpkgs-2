From: "Yureien" <Yureien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expressvpn: init at 3.25.0.13
Date: Sat, 11 Jun 2022 06:36:39 +0000
Message-ID: <175140.rc894985488@nixpkgs.nixlore.dev>
In-Reply-To: <175140.rc889714870@nixpkgs.nixlore.dev>
References: <175140@nixpkgs.nixlore.dev> <175140.rc889714870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175140#discussion_r894985488
X-GitHub-Login: Yureien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/expressvpn.nix b/nixos/modules/services/networking/expressvpn.nix
> @@ -0,0 +1,20 @@
> [...]
> +    '';
> +  };
> +
> +  config = lib.mkIf config.services.expressvpn.enable {
> +    boot.kernelModules = [ "tun" ];
> +
> +    environment.systemPackages = [ pkgs.expressvpn ];
> +    systemd.packages = [ pkgs.expressvpn ];

@SuperSandro2000 implemented the change, can you please review now.
