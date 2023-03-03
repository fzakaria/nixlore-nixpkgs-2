From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {ibus,fcitx5}-rime: support user provided RIME data packages
Date: Fri, 03 Mar 2023 12:21:47 +0000
Message-ID: <219315.rc1124381413@nixpkgs.nixlore.dev>
In-Reply-To: <219315.rc1124345780@nixpkgs.nixlore.dev>
References: <219315@nixpkgs.nixlore.dev> <219315.rc1124345780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219315#discussion_r1124381413
X-GitHub-Login: linyinfeng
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

@Vonfry There are two changes in the patch.

1. This patch moves the `environment.variables, systemPackages, pathsToLink` part from the ibus/fcitx5 modules to the rime module, I think these configs should be defined in the ibus/fcitx5 modules because they are related to the details about how ibus/fcitx5-rime find rime data.
2. I think `config.i18n.inputMethod.rime.enable` is an acceptable change, but it has two disadvantages:
   * Compatibility issue: it's a breaking change to the user's configuration
   * The option will become misleading: users cannot enable rime alone, the option will only work when the proper input method supporting rime is enabled.

   Proper assertions can eliminate the second issue, the main concern is the compatibility issue.
