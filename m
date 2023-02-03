From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: add package-option
Date: Fri, 03 Feb 2023 01:49:11 +0000
Message-ID: <213482.rc1095269027@nixpkgs.nixlore.dev>
In-Reply-To: <213482.patch.528f7bfd5dc7@nixpkgs.nixlore.dev>
References: <213482@nixpkgs.nixlore.dev> <213482.patch.528f7bfd5dc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213482#discussion_r1095269027
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -121,16 +134,17 @@ in {
>        }
>      ];
>      environment = {
> -      systemPackages = [ swayPackage ] ++ cfg.extraPackages;
> +      systemPackages = optional (cfg.package != null) cfg.package ++ cfg.extraPackages;
>        # Needed for the default wallpaper:
> -      pathsToLink = [ "/share/backgrounds/sway" ];
> +      pathsToLink = optional (cfg.package != null) [ "/share/backgrounds/sway" ];

```
nix-repl> :p lib.optional true [ "foo" ]
[ [ "foo" ] ]
```
A pretty common gotcha, should use `lib.optionals` (these namings are really confusing)
