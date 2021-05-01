From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosquitto: harden systemd unit and fix deprecation warnings
Date: Sat, 01 May 2021 18:33:33 +0000
Message-ID: <120536.rc624547742@nixpkgs.nixlore.dev>
In-Reply-To: <120536.rc624547084@nixpkgs.nixlore.dev>
References: <120536@nixpkgs.nixlore.dev> <120536.rc624547084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120536#discussion_r624547742
X-GitHub-Login: mweinelt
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

Hell no. https://github.com/NixOS/nixpkgs/issues/120617

Imagine a loop over all list entries, and for each entry print `CapabilityBoundingSet=$item`. What happens if the list is empty?
