From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gam: init at 6.22
Date: Mon, 27 Jun 2022 07:58:53 +0000
Message-ID: <178893.rc907087057@nixpkgs.nixlore.dev>
In-Reply-To: <178893.patch.59990a614f9a@nixpkgs.nixlore.dev>
References: <178893@nixpkgs.nixlore.dev> <178893.patch.59990a614f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178893#discussion_r907087057
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gam/default.nix b/pkgs/tools/admin/gam/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  ];
> +
> +  # Use XDG-ish dirs for configuration. Maybe more than these needed.
> +  makeWrapperArgs = [
> +      "--set-default GAMUSERCONFIGDIR '~/.config/gam'"
> +      "--set-default GAMCACHEDIR '~/.cache/gam'"
> +      "--set-default GAMDRIVEDIR '~/'"
> +    ];

Maybe something like this could work?

```suggestion
  makeWrapperArgs = [
    "--set-default GAMUSERCONFIGDIR '\''${XDG_CONFIG_HOME:-~/.config}/gam'"
    "--set-default GAMCACHEDIR '\''${XDG_CACHE_HOME:-~/.cache}/gam'"
    "--set-default GAMDRIVEDIR '\$HOME'"
  ];
```
