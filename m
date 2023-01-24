From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Espressobin firmware
Date: Tue, 24 Jan 2023 01:14:33 +0000
Message-ID: <211673.rc1084731403@nixpkgs.nixlore.dev>
In-Reply-To: <211673.patch.acaa3d022e01@nixpkgs.nixlore.dev>
References: <211673@nixpkgs.nixlore.dev> <211673.patch.acaa3d022e01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211673#discussion_r1084731403
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -194,6 +194,17 @@ in {
> [...]
> +    defconfig = "mvebu_espressobin-88f3720_defconfig";
> +    extraMeta.platforms = ["aarch64-linux"];
> +    filesToInstall = ["u-boot.bin"];
> +    src = fetchurl {
> +      url = "ftp://ftp.denx.de/pub/u-boot/u-boot-${version}.tar.bz2";
> +      sha256 = "03wm651ix783s4idj223b0nm3r6jrdnrxs1ncs8s128g72nknhk9";
> +    };
> +    version = "2023.01";

Like @lopsided98 noticed, we should be updating U-Boot first.

We should probably block this PR until our U-Boot build is updated for 2023.01. And then remove this.
