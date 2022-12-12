From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-with-addons: fix not found liblua.so
Date: Mon, 12 Dec 2022 14:34:38 +0000
Message-ID: <204642.rc1045902563@nixpkgs.nixlore.dev>
In-Reply-To: <204642.rc1045666699@nixpkgs.nixlore.dev>
References: <204642@nixpkgs.nixlore.dev> <204642.rc1045666699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204642#discussion_r1045902563
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
> @@ -1,17 +1,20 @@
> -{ symlinkJoin, makeWrapper, fcitx5, fcitx5-lua, fcitx5-configtool, fcitx5-qt, fcitx5-gtk, addons ? [] }:
> +{ lib, symlinkJoin, makeWrapper, fcitx5, fcitx5-configtool, fcitx5-qt, fcitx5-gtk, addons ? [ ] }:
> +
> +with lib;

It is kinda accepted to use it in modules but it is still not great code style even there. We should limit it to scopes where it makes sense like meta.

FYI if something is used a lot in the tree does not mean it fits the current coding standard no things would be done in. Some things are just not yet changed and would only be changed when other refactors happen.
