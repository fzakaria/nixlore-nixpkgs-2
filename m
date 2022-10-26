From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: fix cpu impurity
Date: Wed, 26 Oct 2022 11:36:39 +0000
Message-ID: <197046.rc1005565028@nixpkgs.nixlore.dev>
In-Reply-To: <197046.rc1005557004@nixpkgs.nixlore.dev>
References: <197046@nixpkgs.nixlore.dev> <197046.rc1005557004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197046#discussion_r1005565028
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ncdu/default.nix b/pkgs/tools/misc/ncdu/default.nix
> @@ -19,6 +19,9 @@ stdenv.mkDerivation rec {
>  
>    PREFIX = placeholder "out";
>  
> +  # Avoid CPU feature impurity, see https://github.com/NixOS/nixpkgs/issues/169461
> +  ZIG_FLAGS = "-Drelease-safe -Dcpu=baseline";

It's probably not required, but building with a "release" [mode](https://ziglang.org/documentation/master/#Build-Mode) seems reasonable for nixpkgs (mostly for reproducible builds), and `release-safe` is the one that's used [in most other places](https://github.com/NixOS/nixpkgs/issues/185665#issuecomment-1240555770) so I went with that one.

Which release mode to enable is a discussion that should be had when the zig setup hook is created.
