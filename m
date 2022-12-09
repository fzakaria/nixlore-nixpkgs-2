From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome.zenity: relax meta.platforms
Date: Fri, 09 Dec 2022 16:41:53 +0000
Message-ID: <205247.rc1044633575@nixpkgs.nixlore.dev>
In-Reply-To: <205247.patch.2aedc956a6b5@nixpkgs.nixlore.dev>
References: <205247@nixpkgs.nixlore.dev> <205247.patch.2aedc956a6b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205247#discussion_r1044633575
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/nfd/default.nix b/pkgs/development/lua-modules/nfd/default.nix
> @@ -1,5 +1,5 @@
> -{ fetchFromGitHub, buildLuarocksPackage, lua, pkg-config, lib
> -, substituteAll, zenity }:
> +{ stdenv, fetchFromGitHub, buildLuarocksPackage, lua, pkg-config, lib
> +, substituteAll, zenity, darwin }:

```suggestion
, substituteAll, zenity, AppKit }:
```

then, add `inherit (darwin.apple_sdk.frameworks) AppKit;` in `all-packages.nix`.
