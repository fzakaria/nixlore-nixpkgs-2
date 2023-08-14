From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fcitx5: pass FCITX_ADDON_DIRS to fcitx5-qt via configtool
Date: Mon, 14 Aug 2023 08:20:49 +0000
Message-ID: <246319.rc1293145658@nixpkgs.nixlore.dev>
In-Reply-To: <246319.rc1293135041@nixpkgs.nixlore.dev>
References: <246319@nixpkgs.nixlore.dev> <246319.rc1293135041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246319#discussion_r1293145658
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7818,7 +7818,9 @@ with pkgs;
>  
>    fcitx5 = libsForQt5.callPackage ../tools/inputmethods/fcitx5 { };
>  
> -  fcitx5-with-addons = libsForQt5.callPackage ../tools/inputmethods/fcitx5/with-addons.nix { };
> +  fcitx5-with-addons = libsForQt5.callPackage ../tools/inputmethods/fcitx5/with-addons.nix {
> +    makeWrapper = makeBinaryWrapper;

It works but the I thought the C wrapper is better?
