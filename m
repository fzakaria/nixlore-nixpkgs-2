From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-modemmanager-exporter: init at 0.1.0, add NixOS module
Date: Thu, 16 Jul 2020 21:20:51 +0000
Message-ID: <93291.rc456084781@nixpkgs.nixlore.dev>
In-Reply-To: <93291.patch.a58346a5eecc@nixpkgs.nixlore.dev>
References: <93291@nixpkgs.nixlore.dev> <93291.patch.a58346a5eecc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93291#discussion_r456084781
X-GitHub-Login: mdlayher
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

It just occurred to me that adding the exporter's user to the "networkmanager" group is required in order to call D-Bus methods on the modems, but this wouldn't create an error in CI since there are no modems!

How should this situation be handled? I can't enforce a default for the exporter group setting due to a conflict with the default options attributes for each exporter.
