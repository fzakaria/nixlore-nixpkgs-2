From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-with-addons: fix not found liblua.so
Date: Wed, 07 Dec 2022 23:18:37 +0000
Message-ID: <204642.rc1042773909@nixpkgs.nixlore.dev>
In-Reply-To: <204642.patch.6a2a15948b3c@nixpkgs.nixlore.dev>
References: <204642@nixpkgs.nixlore.dev> <204642.patch.6a2a15948b3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204642#discussion_r1042773909
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix
> @@ -1,13 +1,16 @@
> [...]
> +{ pkgs
> +, lib
> +, stdenv
>  , fetchFromGitHub
>  , cmake
>  , extra-cmake-modules
>  , fcitx5
>  , lua5_3

I prefer when it's just `lua` here and overridden with `lua = lua5_3` in the callPackage call. It's more future proof etc.
