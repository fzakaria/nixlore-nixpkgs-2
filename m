From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udev: set to libudev-zero on static linux
Date: Fri, 27 Jan 2023 15:21:41 +0000
Message-ID: <210276.rc1089083875@nixpkgs.nixlore.dev>
In-Reply-To: <210276.patch.d8efc8271dd7@nixpkgs.nixlore.dev>
References: <210276@nixpkgs.nixlore.dev> <210276.patch.d8efc8271dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210276#discussion_r1089083875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26249,7 +26249,9 @@ with pkgs;
>    };
>  
>  
> -  udev = systemd; # TODO: change to systemdMinimal
> +  udev =
> +    if (with stdenv.hostPlatform; isLinux && isStatic) then libudev-zero
> +    else systemd; # TODO: change to systemdMinimal

lets see how that goes #212975
