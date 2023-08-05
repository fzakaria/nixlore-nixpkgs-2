From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modules/installer/sd-card/sd-image-mips64el.nix: init
Date: Sat, 05 Aug 2023 06:20:38 +0000
Message-ID: <194153.rc1284977835@nixpkgs.nixlore.dev>
In-Reply-To: <194153.rc1278207221@nixpkgs.nixlore.dev>
References: <194153@nixpkgs.nixlore.dev> <194153.rc1278207221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194153#discussion_r1284977835
X-GitHub-Login: ghost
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

@roberth [is insisting](https://github.com/NixOS/nixpkgs/pull/246690#pullrequestreview-1560011489) that it be done this way -- through module parameters.

Perhaps one of you can convince the other.
