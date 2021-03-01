From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dogecoin: 1.14.2 -> 1.14.3
Date: Mon, 01 Mar 2021 18:02:49 +0000
Message-ID: <114769.rc584933809@nixpkgs.nixlore.dev>
In-Reply-To: <114769.rc584931662@nixpkgs.nixlore.dev>
References: <114769@nixpkgs.nixlore.dev> <114769.rc584931662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114769#discussion_r584933809
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/dogecoin.nix b/pkgs/applications/blockchains/dogecoin.nix
> @@ -1,25 +1,22 @@
> -{ lib, stdenv , fetchFromGitHub
> -, pkg-config, autoreconfHook
> -, db5, openssl, boost, zlib, miniupnpc, libevent
> -, protobuf, util-linux, qt4, qrencode
> -, withGui }:
> +{ lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook, db5
> +, openssl, boost, zlib, miniupnpc, libevent, protobuf, qtbase ? null
> +, wrapQtAppsHook ? null, qrencode, withGui }:

Need the `? null` because there's also `dogecoind` which isn't called with `libsForQt5.callPackage`
