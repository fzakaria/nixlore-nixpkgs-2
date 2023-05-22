From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/syncthing: turn into RFC42 style settings
Date: Mon, 22 May 2023 16:58:21 +0000
Message-ID: <233386.rc1200782661@nixpkgs.nixlore.dev>
In-Reply-To: <233386.rc1200693321@nixpkgs.nixlore.dev>
References: <233386@nixpkgs.nixlore.dev> <233386.rc1200693321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233386#discussion_r1200782661
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -615,7 +615,10 @@ in {
>            ];
>          };
>        };
> -      syncthing-init = mkIf (cfg.settings != {}) {
> +      syncthing-init = mkIf (
> +        # we filter all the null values out to easier compare the two sets
> +        (lib.filterAttrsRecursive (_: v: v != null) cfg.settings) != { devices = {}; folders = {}; options = {}; }

maybe we should just filter some more? how about:

```
filterAttrsRecursive (_: v: v != null && v != {} ) cfg.settings
```
