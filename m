From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slskd: init module
Date: Mon, 13 Nov 2023 03:12:14 +0000
Message-ID: <233648.rc1390587191@nixpkgs.nixlore.dev>
In-Reply-To: <233648.patch.4240e77d5290@nixpkgs.nixlore.dev>
References: <233648@nixpkgs.nixlore.dev> <233648.patch.4240e77d5290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233648#discussion_r1390587191
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
> @@ -0,0 +1,211 @@
> [...]
> +
> +    systemd.services.slskd = {
> +      description = "A modern client-server application for the Soulseek file sharing network";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        User = "slskd";

Having configurable user/group support would be helpful for managing permissions. A good example (IMO) is netadata: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/monitoring/netdata.nix#L344-L353
