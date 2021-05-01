From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosquitto: harden systemd unit and fix deprecation warnings
Date: Sat, 01 May 2021 10:09:37 +0000
Message-ID: <120536.rc624487590@nixpkgs.nixlore.dev>
In-Reply-To: <120536.rc624475389@nixpkgs.nixlore.dev>
References: <120536@nixpkgs.nixlore.dev> <120536.rc624475389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120536#discussion_r624487590
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
> @@ -233,15 +232,50 @@ in
> [...]
> +        CapabilityBoundingSet = "";
> +        DevicePolicy = "closed";
> +        LockPersonality = true;
> +        MemoryDenyWriteExecute = true;
> +        NoNewPrivileges = true;
>          PrivateDevices = true;
> +        PrivateUsers = true;
>          PrivateTmp = true;

Somewhat, yeah.
