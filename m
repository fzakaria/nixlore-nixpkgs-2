From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2raya: init at 2.0.0
Date: Sun, 11 Dec 2022 18:01:37 +0000
Message-ID: <204807.rc1045273883@nixpkgs.nixlore.dev>
In-Reply-To: <204807.patch.08d651764f59@nixpkgs.nixlore.dev>
References: <204807@nixpkgs.nixlore.dev> <204807.patch.08d651764f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204807#discussion_r1045273883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
> @@ -0,0 +1,39 @@
> [...]
> +  config = mkIf config.services.v2raya.enable {
> +    environment.systemPackages = [ pkgs.v2raya ];
> +
> +    systemd.services.v2raya = {
> +      unitConfig = {
> +        Description = "v2rayA service";
> +        Documentation = "https://github.com/v2rayA/v2rayA/wiki";
> +        After = [ "network.target" "nss-lookup.target" "iptables.service" "ip6tables.service" ];

This will break if ipv6 is disabled.
