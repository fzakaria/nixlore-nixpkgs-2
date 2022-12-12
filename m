From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-with-addons: fix not found liblua.so
Date: Mon, 12 Dec 2022 12:35:15 +0000
Message-ID: <204642.rc1045776700@nixpkgs.nixlore.dev>
In-Reply-To: <204642.rc1045666699@nixpkgs.nixlore.dev>
References: <204642@nixpkgs.nixlore.dev> <204642.rc1045666699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204642#discussion_r1045776700
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
> @@ -1,17 +1,20 @@
> -{ symlinkJoin, makeWrapper, fcitx5, fcitx5-lua, fcitx5-configtool, fcitx5-qt, fcitx5-gtk, addons ? [] }:
> +{ lib, symlinkJoin, makeWrapper, fcitx5, fcitx5-configtool, fcitx5-qt, fcitx5-gtk, addons ? [ ] }:
> +
> +with lib;

> with lib should not be used globally

Is there any RFC for it or is it a convention that I am not aware of?

IMO, using `with lib;` globally is fine because currently there are 1366[1] modules using `with lib;` and about 1497[2] modules not using it (the actual number is smaller because of the existence of generated `lib.mdDoc` with global `with lib;`).

[1]: `rg -n with\ lib\; nixos/modules | rg -e ':1:' -e ':2:'
 -e ':2:' -e ':3:' -e ':4:' -e ':5:' -e '::' -e ':6:' -e ':7:' -e ':8:' -e ':9:' | wc -l`
[2]: `rg --count-matches 'lib\.' nixos/modules | wc -l`
