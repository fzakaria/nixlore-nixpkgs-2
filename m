From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] digibyte: 7.17.2 -> 7.17.3
Date: Thu, 22 Jul 2021 15:13:13 +0000
Message-ID: <131007.rc674903206@nixpkgs.nixlore.dev>
In-Reply-To: <131007.rc674597488@nixpkgs.nixlore.dev>
References: <131007@nixpkgs.nixlore.dev> <131007.rc674597488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131007#discussion_r674903206
X-GitHub-Login: centromere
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

The following lines exist in [all-packages.nix](https://raw.githubusercontent.com/NixOS/nixpkgs/34425dac6f28df548ef378096a09e3389791de5a/pkgs/top-level/all-packages.nix):
```nix
digibyte = libsForQt514.callPackage ../applications/blockchains/digibyte.nix { withGui = true; };
digibyted = callPackage ../applications/blockchains/digibyte.nix { withGui = false; };
```

As a result, `qtbase` [can be null](https://github.com/NixOS/nixpkgs/runs/3135375532?check_suite_focus=true#step:4:113). What do you think is the best way to proceed?
