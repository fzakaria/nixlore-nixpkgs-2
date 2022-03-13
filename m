From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sun, 13 Mar 2022 23:59:51 +0000
Message-ID: <162624.rc825523767@nixpkgs.nixlore.dev>
In-Reply-To: <162624.patch.dbd49febb5c5@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.patch.dbd49febb5c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r825523767
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -0,0 +1,227 @@
> [...]
> +    };
> +
> +    environment.systemPackages = [ netboxManageScript ];
> +
> +    systemd.targets.netbox = {
> +      description = "Target for all NetBox services";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" "redis-netbox.service" ];

Upstream systemd units want to start after `network-online.target`.

https://github.com/netbox-community/netbox/blob/develop/contrib/netbox.service
