From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dogecoin: cleanup and fix darwin build
Date: Tue, 16 Nov 2021 06:00:02 +0000
Message-ID: <146197.rc749930984@nixpkgs.nixlore.dev>
In-Reply-To: <146197.rc749811639@nixpkgs.nixlore.dev>
References: <146197@nixpkgs.nixlore.dev> <146197.rc749811639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146197#discussion_r749930984
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/dogecoin/default.nix b/pkgs/applications/blockchains/dogecoin/default.nix
> @@ -1,12 +1,14 @@
>  { lib, stdenv , fetchFromGitHub
>  , pkg-config, autoreconfHook
>  , db5, openssl, boost, zlib, miniupnpc, libevent
> -, protobuf, util-linux, qt4, qrencode
> -, withGui }:
> +, protobuf, qtbase ? null
> +, wrapQtAppsHook ? null, qttools, qmake ? null, qrencode

This is why `libsForQt5.callPackage` is used
