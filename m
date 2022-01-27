From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus.exporters.smartctl: fixes
Date: Thu, 27 Jan 2022 13:05:10 +0000
Message-ID: <156998.rc793585445@nixpkgs.nixlore.dev>
In-Reply-To: <156998.patch.12c26aca1fd5@nixpkgs.nixlore.dev>
References: <156998@nixpkgs.nixlore.dev> <156998.patch.12c26aca1fd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156998#discussion_r793585445
X-GitHub-Login: mweinelt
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

This should all overrides with `lib.mkForce` which uses a priority of 50.
