From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosquitto: harden systemd unit and fix deprecation warnings
Date: Sat, 01 May 2021 18:29:43 +0000
Message-ID: <120536.rc624547084@nixpkgs.nixlore.dev>
In-Reply-To: <120536.patch.a2d1d16af82b@nixpkgs.nixlore.dev>
References: <120536@nixpkgs.nixlore.dev> <120536.patch.a2d1d16af82b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120536#discussion_r624547084
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
> @@ -233,15 +232,50 @@ in
>          ExecStart = "${pkgs.mosquitto}/bin/mosquitto -c ${mosquittoConf}";
>          ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
>  
> -        ProtectSystem = "strict";
> -        ProtectHome = true;
> +        # Hardening
> +        CapabilityBoundingSet = "";

Should this be
```suggestion
        CapabilityBoundingSet = [ ];
```
so that merging works?
