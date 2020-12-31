From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: build dtbs in parallel
Date: Thu, 31 Dec 2020 13:04:30 +0000
Message-ID: <106846.rc550479309@nixpkgs.nixlore.dev>
In-Reply-To: <106846.rc544038001@nixpkgs.nixlore.dev>
References: <106846@nixpkgs.nixlore.dev> <106846.rc544038001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106846#discussion_r550479309
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -188,7 +188,8 @@ let
>        postInstall = (optionalString installsFirmware ''
>          mkdir -p $out/lib/firmware
>        '') + (if (platform ? kernelDTB && platform.kernelDTB) then ''
> -        make $makeFlags "''${makeFlagsArray[@]}" dtbs dtbs_install INSTALL_DTBS_PATH=$out/dtbs
> +        make -j$NIX_BUILD_CORES $makeFlags "''${makeFlagsArray[@]}" dtbs INSTALL_DTBS_PATH=$out/dtbs
> +        make -j$NIX_BUILD_CORES $makeFlags "''${makeFlagsArray[@]}" dtbs_install INSTALL_DTBS_PATH=$out/dtbs

I'm reluctant to comment this here, because there's a huge amount of software that has this issue and documenting it only for linux would be weird. What do you think of the alternative approach I've pushed here?
