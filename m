From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dogecoin: cleanup and fix darwin build
Date: Tue, 16 Nov 2021 09:31:06 +0000
Message-ID: <146197.rc750076881@nixpkgs.nixlore.dev>
In-Reply-To: <146197.patch.c2472d03bc8b@nixpkgs.nixlore.dev>
References: <146197@nixpkgs.nixlore.dev> <146197.patch.c2472d03bc8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146197#discussion_r750076881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/dogecoin/default.nix b/pkgs/applications/blockchains/dogecoin/default.nix
> @@ -1,12 +1,14 @@
> [...]
>  , pkg-config, autoreconfHook
>  , db5, openssl, boost, zlib, miniupnpc, libevent
> -, protobuf, util-linux, qt4, qrencode
> -, withGui }:
> +, protobuf, qtbase ? null
> +, wrapQtAppsHook ? null, qttools, qmake ? null, qrencode
> +, withGui, withUpnp ? true, withUtils ? true, withWallet ? true
> +, withZmq ? true, zeromq, util-linux ? null, Cocoa ? null }:

```suggestion
, withZmq ? true, zeromq, util-linux, Cocoa }:
```
if those are null something is broken.
