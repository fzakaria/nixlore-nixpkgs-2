From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] digibyte: 7.17.2 -> 7.17.3
Date: Mon, 26 Jul 2021 14:02:57 +0000
Message-ID: <131007.rc676633577@nixpkgs.nixlore.dev>
In-Reply-To: <131007.rc674597488@nixpkgs.nixlore.dev>
References: <131007@nixpkgs.nixlore.dev> <131007.rc674597488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131007#discussion_r676633577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/digibyte.nix b/pkgs/applications/blockchains/digibyte.nix
> @@ -1,33 +1,21 @@
> [...]
> -, zeromq
> -, withGui
> -, qtbase ? null
> -, qttools ? null
> -, wrapQtAppsHook ? null
> +{ lib, stdenv, fetchFromGitHub, openssl, boost, libevent, autoreconfHook
> +, db4, pkg-config, protobuf, hexdump, zeromq, withGui ? true, qtbase ? null
> +, qttools ? null, wrapQtAppsHook ? null

It cannot be null. The package is still defined. If that throws an eval error the package is wrong.

Lets change the second callPackage to also use libsForQt.
