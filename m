From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-modemmanager-exporter: init at 0.1.0, add NixOS module
Date: Fri, 17 Jul 2020 10:43:48 +0000
Message-ID: <93291.rc456366093@nixpkgs.nixlore.dev>
In-Reply-To: <93291.rc456084781@nixpkgs.nixlore.dev>
References: <93291@nixpkgs.nixlore.dev> <93291.rc456084781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93291#discussion_r456366093
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/modemmanager.nix b/nixos/modules/services/monitoring/prometheus/exporters/modemmanager.nix
> @@ -0,0 +1,35 @@
> [...]
> +    };
> +  };
> +  serviceOpts = {
> +    serviceConfig = {
> +      # Required in order to authenticate with ModemManager via D-Bus.
> +      DynamicUser = false;
> +      # TODO: how should this be plumbed in?
> +      # Group = "networkmanager";

Would ~`SupplementalGroups`~ `SupplementaryGroups` maybe help here? (see `man 5 systemd.exec`)
