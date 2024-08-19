From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openrct2: Add OpenRCT2 service module
Date: Mon, 19 Aug 2024 20:42:52 +0000
Message-ID: <225867.rc1722327305@nixpkgs.nixlore.dev>
In-Reply-To: <225867.patch.3c294406012a@nixpkgs.nixlore.dev>
References: <225867@nixpkgs.nixlore.dev> <225867.patch.3c294406012a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225867#discussion_r1722327305
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/openrct2.nix b/nixos/modules/services/games/openrct2.nix
> @@ -0,0 +1,288 @@
> [...]
> +      };
> +    } park.settings;
> +
> +  format = pkgs.formats.ini {};
> +
> +  parkConfigs = mapAttrs (name: value: mkParkConfig name value) cfg.parks;
> +
> +  parkConfigFiles = mapAttrs (name: value: format.generate "${name}-config.ini" value) parkConfigs;

this doesn't need to be η-expanded
```suggestion
  parkConfigFiles = mapAttrs (name: format.generate "${name}-config.ini") parkConfigs;
```
