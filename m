From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modules/installer/sd-card/sd-image-mips64el.nix: init
Date: Sat, 05 Aug 2023 21:02:15 +0000
Message-ID: <194153.rc1285122954@nixpkgs.nixlore.dev>
In-Reply-To: <194153.rc1278207221@nixpkgs.nixlore.dev>
References: <194153@nixpkgs.nixlore.dev> <194153.rc1278207221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194153#discussion_r1285122954
X-GitHub-Login: samueldr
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

(I left a comment on the other PR)

There is no convincing to do, and we agree, and this comment here agrees with the idea that cross-compilation is configured through the NixOS configuration.
