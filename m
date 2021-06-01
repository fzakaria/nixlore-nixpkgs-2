From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iwd: add settings option
Date: Tue, 01 Jun 2021 13:11:06 +0000
Message-ID: <123747.rc643088589@nixpkgs.nixlore.dev>
In-Reply-To: <123747.patch.65bdca8bdbd9@nixpkgs.nixlore.dev>
References: <123747@nixpkgs.nixlore.dev> <123747.patch.65bdca8bdbd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123747#discussion_r643088589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -15,6 +36,10 @@ in {
>        '';
>      }];
>  
> +    environment.etc."iwd/main.conf".source =
> +      let ini = pkgs.formats.ini {};
> +      in ini.generate "main.conf" cfg.settings;

```suggestion
    environment.etc."iwd/main.conf".source = (pkgs.formats.ini {}).generate "main.conf" cfg.settings;
```
