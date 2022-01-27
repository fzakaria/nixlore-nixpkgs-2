From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus.exporters.smartctl: fixes
Date: Thu, 27 Jan 2022 15:56:48 +0000
Message-ID: <156998.rc793754253@nixpkgs.nixlore.dev>
In-Reply-To: <156998.rc793585445@nixpkgs.nixlore.dev>
References: <156998@nixpkgs.nixlore.dev> <156998.rc793585445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156998#discussion_r793754253
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix b/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix
> @@ -41,13 +41,23 @@ in {
> [...]
>        ];
>        CapabilityBoundingSet = [
> +        "CAP_RAW_SYSIO"
>          "CAP_SYS_ADMIN"
>        ];
>        DevicePolicy = "closed";
> -      DeviceAllow = lib.mkForce cfg.devices;
> +      DeviceAllow = lib.mkOverride 100 (

The description of the devices option should maybe be adjusted to reflect that not setting it will do some kind of autodiscovery.
