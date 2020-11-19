From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/k3s: Update service to match upstream
Date: Thu, 19 Nov 2020 23:23:02 +0000
Message-ID: <103228.rc527270330@nixpkgs.nixlore.dev>
In-Reply-To: <103228.rc523891550@nixpkgs.nixlore.dev>
References: <103228@nixpkgs.nixlore.dev> <103228.rc523891550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103228#discussion_r527270330
X-GitHub-Login: ThinkChaos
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

Right I had seen that before but forgot, thanks!
