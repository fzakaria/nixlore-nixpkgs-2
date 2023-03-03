From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {ibus,fcitx5}-rime: support user provided RIME data packages
Date: Fri, 03 Mar 2023 12:05:09 +0000
Message-ID: <219315.rc1124364410@nixpkgs.nixlore.dev>
In-Reply-To: <219315.rc1124345780@nixpkgs.nixlore.dev>
References: <219315@nixpkgs.nixlore.dev> <219315.rc1124345780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219315#discussion_r1124364410
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/fcitx5.nix b/nixos/modules/i18n/input-method/fcitx5.nix
> @@ -5,7 +5,7 @@ with lib;
>  let
>    im = config.i18n.inputMethod;
>    cfg = im.fcitx5;
> -  addons = cfg.addons ++ optional cfg.enableRimeData pkgs.rime-data;
> +  addons = cfg.addons;
>    fcitx5Package = pkgs.fcitx5-with-addons.override { inherit addons; };
>    whetherRimeDataDir = any (p: p.pname == "fcitx5-rime") cfg.addons;

I create [a patch](https://gist.github.com/Vonfry/5cfe2343d72ca02a84a7a91749556ad3) for this suggestion **without test**.
