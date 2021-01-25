From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level, lib: Remove platform attribute of platforms
Date: Mon, 25 Jan 2021 17:35:44 +0000
Message-ID: <110544.rc563911760@nixpkgs.nixlore.dev>
In-Reply-To: <110544.rc563828722@nixpkgs.nixlore.dev>
References: <110544@nixpkgs.nixlore.dev> <110544.rc563828722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110544#discussion_r563911760
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
> @@ -103,6 +103,6 @@ in
>  
>      system.build.installBootLoader = builder;
>      system.boot.loader.id = "raspberrypi";
> -    system.boot.loader.kernelFile = platform.kernelTarget;

Good question. `nix-build -E '(import ./. {}).nixos { boot.loader.raspberryPi.enable = true; boot.loader.grub.enable = false; fileSystems."/".device = "e"; }'` should work.
