From: "ManoftheSea" <ManoftheSea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Espressobin firmware
Date: Tue, 24 Jan 2023 03:06:52 +0000
Message-ID: <211673.rc1084778521@nixpkgs.nixlore.dev>
In-Reply-To: <211673.rc1084731403@nixpkgs.nixlore.dev>
References: <211673@nixpkgs.nixlore.dev> <211673.rc1084731403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211673#discussion_r1084778521
X-GitHub-Login: ManoftheSea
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

Alright.  The u-boot code does work on older revisions, just that I contributed a patch that fixes overwriting environment variables that only made it into 2023.01.  Would you like me to add a revision to remove the version?
