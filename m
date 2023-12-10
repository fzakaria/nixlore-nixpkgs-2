From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: update config to match new schema, update package and fix update script
Date: Sun, 10 Dec 2023 18:06:56 +0000
Message-ID: <247828.rc1421793109@nixpkgs.nixlore.dev>
In-Reply-To: <247828.patch.c60dd90d1f04@nixpkgs.nixlore.dev>
References: <247828@nixpkgs.nixlore.dev> <247828.patch.c60dd90d1f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247828#discussion_r1421793109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -124,18 +134,29 @@ in
> [...]
> +        message =
> +          "AdGuard option `settings.bind_host' has been superseded by `services.adguardhome.port'";
> +      }
> +      {
> +        assertion = settings != null -> cfg.mutableSettings
> +          || hasAttrByPath [ "dns" "bootstrap_dns" ] settings;
>          message =
>            "AdGuard setting dns.bootstrap_dns needs to be configured for a minimal working configuration";

```suggestion
        message = "AdGuard option `settings.bind_host' has been superseded by `services.adguardhome.port'";
      }
      {
        assertion = settings != null -> cfg.mutableSettings
          || hasAttrByPath [ "dns" "bootstrap_dns" ] settings;
        message = "AdGuard setting dns.bootstrap_dns needs to be configured for a minimal working configuration";
```
