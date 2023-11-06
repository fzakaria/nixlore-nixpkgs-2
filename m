From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: update config to match new schema, update package and fix update script
Date: Mon, 06 Nov 2023 22:39:06 +0000
Message-ID: <247828.rc1384122790@nixpkgs.nixlore.dev>
In-Reply-To: <247828.rc1303215248@nixpkgs.nixlore.dev>
References: <247828@nixpkgs.nixlore.dev> <247828.rc1303215248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247828#discussion_r1384122790
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -12,23 +13,18 @@ let
> [...]
> -
> -  imports =
> -    let cfgPath = [ "services" "adguardhome" ];
> -    in
> -    [
> -      (mkRenamedOptionModuleWith { sinceRelease = 2211; from = cfgPath ++ [ "host" ]; to = cfgPath ++ [ "settings" "bind_host" ]; })
> -      (mkRenamedOptionModuleWith { sinceRelease = 2211; from = cfgPath ++ [ "port" ]; to = cfgPath ++ [ "settings" "bind_port" ]; })
> -    ];

That is likely due to the implementation of `mkRenamedOptionModuleWith`, which tries to create an option in the `nullOr` type of `settings`.

Alternative might be to manually add `assertions` in line 120. My suggestion would be:
```nix

      {
        assertion = cfg.settings != null -> !(hasAttrByPath [ "bind_host" ] cfg.settings);
        message = "AdGuard option `settings.bind_host' has been superseded by `services.adguardhome.host'";
      }
      {
        assertion = cfg.settings != null -> !(hasAttrByPath [ "bind_port" ] cfg.settings);
        message = "AdGuard option `settings.bind_host' has been superseded by `services.adguardhome.port'";
      }
```

That should catch misconfigurations early.
