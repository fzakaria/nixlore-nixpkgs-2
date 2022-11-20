From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Sun, 20 Nov 2022 15:19:44 +0000
Message-ID: <202015.rc1027307013@nixpkgs.nixlore.dev>
In-Reply-To: <202015.rc1027278494@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.rc1027278494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1027307013
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -259,6 +284,8 @@ stdenv.mkDerivation rec {
>      description = "A cross-platform application framework for C++";
>      license = with licenses; [ fdl13Plus gpl2Plus lgpl21Plus lgpl3Plus ];
>      maintainers = with maintainers; [ milahu nickcao LunNova ];
> -    platforms = platforms.linux;
> +    platforms = platforms.unix;
> +    # Qt targets macOS 10.14+
> +    broken = stdenv.isDarwin && stdenv.isx86_64;

Thanks! Added x86_64-darwin support.
