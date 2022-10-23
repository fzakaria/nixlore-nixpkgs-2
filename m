From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: add qt6 build, move legacy qt5 build to prismlauncher-qt5
Date: Sun, 23 Oct 2022 00:06:20 +0000
Message-ID: <197150.rc1002602610@nixpkgs.nixlore.dev>
In-Reply-To: <197150.rc1002596929@nixpkgs.nixlore.dev>
References: <197150@nixpkgs.nixlore.dev> <197150.rc1002596929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197150#discussion_r1002602610
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34254,7 +34254,9 @@ with pkgs;
>  
>    planetary_annihilation = callPackage ../games/planetaryannihilation { };
>  
> -  prismlauncher = libsForQt5.callPackage ../games/prismlauncher { };
> +  prismlauncher-qt5 = libsForQt5.callPackage ../games/prismlauncher { };

The reason why upstream maintains Qt 5 support, is that some users on Linux do not have theming engines capable of supporting Qt 6. The KDE project has yet to release KDE Frameworks 6 which is why most Plasma and LXQt users still prefer to use Qt 5 apps over Qt 6 ones.
