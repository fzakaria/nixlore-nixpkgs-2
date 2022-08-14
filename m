From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppsspp: add SDL and headless
Date: Sun, 14 Aug 2022 20:35:44 +0000
Message-ID: <186441.rc945339434@nixpkgs.nixlore.dev>
In-Reply-To: <186441.rc945230652@nixpkgs.nixlore.dev>
References: <186441@nixpkgs.nixlore.dev> <186441.rc945230652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186441#discussion_r945339434
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ppsspp/default.nix b/pkgs/applications/emulators/ppsspp/default.nix
> @@ -1,72 +1,128 @@
> [...]
>      "-DUSE_SYSTEM_LIBZIP=ON"
>      "-DUSE_SYSTEM_SNAPPY=ON"
> -    "-DUSING_QT_UI=ON"
> +    "-DUSE_WAYLAND_WSI=${if vulkanWayland then "ON" else "OFF"}"
> +    "-DUSING_QT_UI=${if enableQt then "ON" else "OFF"}"
>    ];
>  
> +  desktopItem = makeDesktopItem {

> Is it better to upstream this dekstop item?

This is not always desirable for many projects. Desktop items are XGD specific IIRC.
