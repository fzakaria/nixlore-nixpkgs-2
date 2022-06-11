From: "Yureien" <Yureien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expressvpn: init at 3.25.0.13
Date: Sat, 11 Jun 2022 11:42:26 +0000
Message-ID: <175140.rc895013418@nixpkgs.nixlore.dev>
In-Reply-To: <175140.rc895012151@nixpkgs.nixlore.dev>
References: <175140@nixpkgs.nixlore.dev> <175140.rc895012151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175140#discussion_r895013418
X-GitHub-Login: Yureien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/expressvpn.nix b/nixos/modules/services/networking/expressvpn.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  config = mkIf config.services.expressvpn.enable {
> +    boot.kernelModules = [ "tun" ];
> +
> +    systemd.services.expressvpn = {
> +      description = "ExpressVPN Daemon";
> +      serviceConfig = {
> +        ExecStart = "${pkgs.expressvpn}/bin/expressvpnd";

I don't think it's required for now. I'll add an option to configure package if there's ever a separate `expressvpn` package.
