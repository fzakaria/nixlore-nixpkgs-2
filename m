From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/litestream: init
Date: Sun, 25 Jul 2021 13:17:17 +0000
Message-ID: <129468.rc676145329@nixpkgs.nixlore.dev>
In-Reply-To: <129468.rc676133311@nixpkgs.nixlore.dev>
References: <129468@nixpkgs.nixlore.dev> <129468.rc676133311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129468#discussion_r676145329
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/litestream/default.nix b/nixos/modules/services/network-filesystems/litestream/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +      description = "Litestream";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "networking.target" ];
> +      serviceConfig = {
> +        EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +        ExecStart = "${cfg.package}/bin/litestream replicate";
> +        Restart = "always";
> +        User = "litestream";

Agreed, I'm not sure anymore about how we access the grafana users data, but not setting a group is never an idea, as it defaults to something (root? nogroup) and collects alot of services in there.
