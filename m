From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: unset QT_SCREEN_SCALE_FACTORS in wrapper
Date: Fri, 30 Jun 2023 03:09:13 +0000
Message-ID: <240623.rc1247364430@nixpkgs.nixlore.dev>
In-Reply-To: <240623.patch.72791eb73267@nixpkgs.nixlore.dev>
References: <240623@nixpkgs.nixlore.dev> <240623.patch.72791eb73267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240623#discussion_r1247364430
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
> @@ -190,7 +190,9 @@ stdenv.mkDerivation rec {
>        "''${gappsWrapperArgs[@]}" \
>        "''${qtWrapperArgs[@]}" \
>        --prefix LD_LIBRARY_PATH : "${xorg.libXcursor}/lib" \
> -      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
> +      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
> +      --unset  QT_SCREEN_SCALE_FACTORS \

Add a comment to explain why we need unset `QT_SCREEN_SCALE_FACTORS`


There doesn't seem to be a better solution until this bug is fixed upstream
