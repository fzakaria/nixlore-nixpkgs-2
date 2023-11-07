From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: update config to match new schema, update package and fix update script
Date: Tue, 07 Nov 2023 21:40:42 +0000
Message-ID: <247828.rc1385618477@nixpkgs.nixlore.dev>
In-Reply-To: <247828.patch.c60dd90d1f04@nixpkgs.nixlore.dev>
References: <247828@nixpkgs.nixlore.dev> <247828.patch.c60dd90d1f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247828#discussion_r1385618477
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/adguardhome.nix b/nixos/tests/adguardhome.nix
> @@ -2,41 +2,81 @@
> [...]
> +                sha256 = "sha256-XiWExZZbtCdl/1Koi1dTKsiLl5xSwpI8LiGxjX2yT+A=";
> +                url =
> +                  "https://github.com/AdguardTeam/AdGuardHome/releases/download/v0.107.32/AdGuardHome_linux_armv7.tar.gz";
> +              };
> +            }.${pkgs.stdenv.hostPlatform.system};
> +
> +          passthru.schema_version = 20;
> +        });

I was actually thinking something in the line of:
```suggestion
    schemaVersionBefore23 = { pkgs, ... }: {
      services.adguardhome = {
        enable = true;
        settings.schema_version = 20;
```

This will cause the defaults to get populated differently. My intention was to only test that populating with an older `schema_version` style inside `settings` should still set the host/port correctly, as that changed with `schema_version` 23.

(Also note the change of name in the suggestion, this needs to be fixed in the `testScript` as well)
