From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] saleae-logic-2: 2.3.33 -> 2.3.37 + add lib dependencies
Date: Thu, 16 Sep 2021 18:27:42 +0000
Message-ID: <136496.rc710371992@nixpkgs.nixlore.dev>
In-Reply-To: <136496.patch.29a24106beb8@nixpkgs.nixlore.dev>
References: <136496@nixpkgs.nixlore.dev> <136496.patch.29a24106beb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136496#discussion_r710371992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/saleae-logic-2/default.nix b/pkgs/development/tools/misc/saleae-logic-2/default.nix
> @@ -1,21 +1,60 @@
> [...]
> +    in
> +      ''
> +        mkdir -p $out/etc/udev/rules.d
> +        cp ${appimageContents}/resources/linux/99-SaleaeLogic.rules $out/etc/udev/rules.d/
> +      '';
> +
> +  profile = ''
> +    export XDG_DATA_DIRS="${xdg_dirs}''${XDG_DATA_DIRS:+:"''$XDG_DATA_DIRS"}"

```suggestion
    export XDG_DATA_DIRS=${gtk3}/share/gsettings-schemas/${gtk3.name}''${XDG_DATA_DIRS:+:"''$XDG_DATA_DIRS"}"
```
