From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Wed, 06 Jan 2021 23:22:30 +0000
Message-ID: <101454.rc553014571@nixpkgs.nixlore.dev>
In-Reply-To: <101454.patch.7cf5a0efb9d9@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev> <101454.patch.7cf5a0efb9d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#discussion_r553014571
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/hardkernel-firmware.nix b/pkgs/misc/uboot/hardkernel-firmware.nix
> @@ -0,0 +1,129 @@
> [...]
> +  firmwareOdroidC4 = buildHardkernelFirmware {
> +    name = "firmware-odroid-c4";
> +    defconfig = "odroidc4_defconfig";
> +    version = "2015.01";
> +    src = fetchgit {
> +      url = "https://github.com/hardkernel/u-boot.git";
> +      rev = "12c58e94e533b85a19d2f83d1c0a34345764ca07"; # "odroidg12-v2015.01"
> +      sha256 = "06xmj8ksyx21qfdyq84lj029778vj30kwlrb91yj7bhwjxcz0qzn";

```suggestion
      sha256 = "110f8i2aj8p8b6ycw2hvilkp47vw754vdwv6vkpap8wmgkk90fjz";
```

That hash seems to be wrong:

    hash mismatch in fixed-output derivation '/nix/store/9mlfg5xlydnncrkin0l13vplf36ism82-u-boot-12c58e9':
      wanted: sha256:06xmj8ksyx21qfdyq84lj029778vj30kwlrb91yj7bhwjxcz0qzn
      got:    sha256:110f8i2aj8p8b6ycw2hvilkp47vw754vdwv6vkpap8wmgkk90fjz
