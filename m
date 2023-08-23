From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: update config to match new schema, update package and fix update script
Date: Wed, 23 Aug 2023 21:19:52 +0000
Message-ID: <247828.rc1303552799@nixpkgs.nixlore.dev>
In-Reply-To: <247828.patch.c60dd90d1f04@nixpkgs.nixlore.dev>
References: <247828@nixpkgs.nixlore.dev> <247828.patch.c60dd90d1f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247828#discussion_r1303552799
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -12,23 +13,18 @@ let
> [...]
> +    then cfg.settings // {
> +      http.address = "${cfg.host}:${toString cfg.port}";
> +    } else null;
> +
> +  configFile = pkgs.writeTextFile rec {
>      name = "AdGuardHome.yaml";
> -    text = builtins.toJSON cfg.settings;
> +    text = builtins.readFile (settingsFormat.generate name settings);

I believe this leads to IFD. Maybe you could do something like this instead?

```nix
configFile = (settingsFormat.generate name settings).overrideAttrs (oldAttrs: {
  checkPhase = "${pkgs.adguardhome}/bin/adguardhome -c $out --check-config";
});
```
