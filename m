From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Mon, 21 Nov 2022 09:12:14 +0000
Message-ID: <202015.rc1027748133@nixpkgs.nixlore.dev>
In-Reply-To: <202015.rc1027743248@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.rc1027743248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1027748133
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -152,16 +163,19 @@ stdenv.mkDerivation rec {
>      xorg.libXtst
>      xorg.xcbutilcursor
>      libepoxy
> -  ] ++ (with unixODBCDrivers; [

Because `with unixODBCDrivers; [ sqlite ]` erroneously evaluates to `sqlite` instead.
