From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoipupdate: Replace the old `geoip-updater` module
Date: Fri, 30 Apr 2021 00:22:09 +0000
Message-ID: <121145.rc623507457@nixpkgs.nixlore.dev>
In-Reply-To: <121145.patch.f5f8341c76ff@nixpkgs.nixlore.dev>
References: <121145@nixpkgs.nixlore.dev> <121145.patch.f5f8341c76ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121145#discussion_r623507457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/geoipupdate.nix b/nixos/modules/services/misc/geoipupdate.nix
> @@ -0,0 +1,145 @@
> [...]
> +              };
> +            };
> +
> +            geoipupdateConf = pkgs.writeText "discourse.conf" (geoipupdateKeyValue cfg.settings);
> +
> +            script = ''
> +              mkdir -p "${cfg.settings.DatabaseDirectory}"
> +              chmod 755 "${cfg.settings.DatabaseDirectory}"

```suggestion
              mkdir -p -m 755 "${cfg.settings.DatabaseDirectory}"
```
