From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8814au: move to a more maintained fork
Date: Wed, 19 May 2021 06:29:21 +0000
Message-ID: <123632.rc634947388@nixpkgs.nixlore.dev>
In-Reply-To: <123632.rc634946311@nixpkgs.nixlore.dev>
References: <123632@nixpkgs.nixlore.dev> <123632.rc634946311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123632#discussion_r634947388
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8814au/default.nix b/pkgs/os-specific/linux/rtl8814au/default.nix
> @@ -31,9 +31,8 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
>      description = "Realtek 8814AU USB WiFi driver";
> -    homepage = "https://github.com/zebulon2/rtl8814au";
> -    license = licenses.gpl2;
> +    homepage = "https://github.com/morrownr/8814au";
> +    license = licenses.gpl2Only;
>      maintainers = [ maintainers.lassulus ];
> -    platforms = [ "x86_64-linux" "i686-linux" ];

The fork supports `aarch64`, so no need to isolate platforms to `x86_64` and `i686`.

I could set it to `platforms.linux` but wouldn't that be redundant since this is in the `os-specific/linux` directory?
