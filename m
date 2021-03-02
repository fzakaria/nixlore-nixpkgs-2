From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dogecoin: 1.14.2 -> 1.14.3
Date: Tue, 02 Mar 2021 12:55:47 +0000
Message-ID: <114769.rc585540531@nixpkgs.nixlore.dev>
In-Reply-To: <114769.patch.2c4a9ef42712@nixpkgs.nixlore.dev>
References: <114769@nixpkgs.nixlore.dev> <114769.patch.2c4a9ef42712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114769#discussion_r585540531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/dogecoin.nix b/pkgs/applications/blockchains/dogecoin.nix
> @@ -1,29 +1,32 @@
> [...]
> -, pkg-config, autoreconfHook
> -, db5, openssl, boost, zlib, miniupnpc, libevent
> -, protobuf, util-linux, qt4, qrencode
> -, withGui }:
> +{ lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook, db5
> +, openssl, boost, zlib, miniupnpc, libevent, protobuf, qtbase ? null
> +, wrapQtAppsHook ? null, qttools ? null, qmake ? null, qrencode, withGui
> +, hexdump, Cocoa ? null }:

```suggestion
, wrapQtAppsHook, qttools, qmake, qrencode, withGui
, hexdump, Cocoa }:
```

That should be required if it is behind a with flag.
