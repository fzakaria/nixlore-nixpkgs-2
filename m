From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Xray package, mostly a copy of v2ray, but with better UDP support
Date: Sat, 22 Oct 2022 14:23:46 +0000
Message-ID: <197072.rc1002494209@nixpkgs.nixlore.dev>
In-Reply-To: <197072.r1152003228@nixpkgs.nixlore.dev>
References: <197072@nixpkgs.nixlore.dev> <197072.r1152003228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197072#discussion_r1002494209
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
> @@ -0,0 +1,95 @@
> [...]
> +        description = lib.mdDoc ''
> +          Which xray package to use.
> +        '';
> +      };
> +
> +      configFile = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;

```suggestion
        type = types.path;
        default = (pkgs.formats.json {}).generate "config.json" cfg.settings;
        defaultText = "A configuration file generated from `services.xray.settings`."
```

Optionally you can add back in validation, but I wanted a simple example to show you so I didn't.
