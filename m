From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-modemmanager-exporter: init at 0.1.0, add NixOS module
Date: Fri, 17 Jul 2020 17:46:48 +0000
Message-ID: <93291.rc456586103@nixpkgs.nixlore.dev>
In-Reply-To: <93291.rc456084781@nixpkgs.nixlore.dev>
References: <93291@nixpkgs.nixlore.dev> <93291.rc456084781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93291#discussion_r456586103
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

Oh good. Just to be sure, would it be enough to use a dynamically allocated user instead with `DynamicUser = true`, while also setting `Group = "networkmanager"`?
The test still seems to work, but as you mentioned, this would not fail without any modems.
