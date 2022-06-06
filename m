From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expressvpn: init at 3.25.0.13
Date: Mon, 06 Jun 2022 00:36:59 +0000
Message-ID: <175140.rc889759077@nixpkgs.nixlore.dev>
In-Reply-To: <175140.rc889714870@nixpkgs.nixlore.dev>
References: <175140@nixpkgs.nixlore.dev> <175140.rc889714870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175140#discussion_r889759077
X-GitHub-Login: SuperSandro2000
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

That gets added to every systemd unit which we don't want. https://search.nixos.org/options?channel=unstable&show=systemd.packages&from=0&size=50&sort=relevance&type=packages&query=systemd.packages+
