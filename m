From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use U-Boot for the Raspberry Pi 4-specific image
Date: Thu, 31 Dec 2020 17:20:29 +0000
Message-ID: <97883.rc550575085@nixpkgs.nixlore.dev>
In-Reply-To: <97883.rc543627700@nixpkgs.nixlore.dev>
References: <97883@nixpkgs.nixlore.dev> <97883.rc543627700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97883#discussion_r550575085
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -314,6 +314,18 @@ in {
> [...]
> +    filesToInstall = ["u-boot.bin"];
> +  };
> +
> +  ubootRaspberryPi4_64bit = buildUBoot {
> +    defconfig = "rpi_4_defconfig";
> +    extraMeta.platforms = ["aarch64-linux"];
> +    filesToInstall = ["u-boot.bin"];
> +  };

It should be easy for anyone to use  these configs already with a custom buildUBoot. If it turns out there is a big difference, we can still switch to them or provide additional builds.
