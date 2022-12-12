From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-with-addons: fix not found liblua.so
Date: Mon, 12 Dec 2022 12:51:43 +0000
Message-ID: <204642.rc1045792312@nixpkgs.nixlore.dev>
In-Reply-To: <204642.rc1045666699@nixpkgs.nixlore.dev>
References: <204642@nixpkgs.nixlore.dev> <204642.rc1045666699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204642#discussion_r1045792312
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
> @@ -1,17 +1,20 @@
> -{ symlinkJoin, makeWrapper, fcitx5, fcitx5-lua, fcitx5-configtool, fcitx5-qt, fcitx5-gtk, addons ? [] }:
> +{ lib, symlinkJoin, makeWrapper, fcitx5, fcitx5-configtool, fcitx5-qt, fcitx5-gtk, addons ? [ ] }:
> +
> +with lib;

> Is there any RFC for it or is it a convention that I am not aware of?

Not that I know of, supersandro has his own set of conventions. Using `with` in a too broad scope is frowned upon because it breaks tooling, can generate "subtle" errors. It's better to use `with lib;` in a minimal scope unlike here. In this peculiare instance, it could have been moved to `postBuild = with lib; ...`
