From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/k3s: Update service to match upstream
Date: Mon, 16 Nov 2020 04:17:26 +0000
Message-ID: <103228.rc523891550@nixpkgs.nixlore.dev>
In-Reply-To: <103228.patch.0b7c8b92f4a3@nixpkgs.nixlore.dev>
References: <103228@nixpkgs.nixlore.dev> <103228.patch.0b7c8b92f4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103228#discussion_r523891550
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -78,7 +78,8 @@ in
>  
>      systemd.services.k3s = {
>        description = "k3s service";
> -      after = mkIf cfg.docker [ "docker.service" ];
> +      after = [ "network-online.service" "firewall.service" ] ++ (if cfg.docker then [ "docker.service" ] else []);

This can be ` ++ (optional cfg.docker [ "docker.service" ])`, which I think is slightly more idiomatic.
