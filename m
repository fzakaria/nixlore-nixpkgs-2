From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modules/installer/sd-card/sd-image-mips64el.nix: init
Date: Sat, 19 Aug 2023 13:40:39 +0000
Message-ID: <194153.rc1299188073@nixpkgs.nixlore.dev>
In-Reply-To: <194153.rc1278207221@nixpkgs.nixlore.dev>
References: <194153@nixpkgs.nixlore.dev> <194153.rc1278207221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194153#discussion_r1299188073
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image-mips64el.nix b/nixos/modules/installer/sd-card/sd-image-mips64el.nix
> @@ -0,0 +1,35 @@
> [...]
> +  services.xserver.libinput.enable = lib.mkForce false;
> +
> +  boot.consoleLogLevel = lib.mkDefault 7;
> +  boot.kernelParams = [ "console=ttyS0,115200" ];
> +  boot.initrd.includeDefaultModules = false;
> +
> +  nixpkgs.buildPlatform = builtins.currentSystem;
> +  nixpkgs.hostPlatform = lib.systems.examples.octeon;

This module is a "profile" module that's specifically about mips64el, so it does make sense to set a default `hostPlatform`, but `buildPlatform` is not specific to mips64el hosts and therefore shouldn't be set here.
