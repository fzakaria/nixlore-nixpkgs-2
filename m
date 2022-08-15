From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writefreely: refactor, nixos/writefreely: init
Date: Mon, 15 Aug 2022 16:17:13 +0000
Message-ID: <185738.rc945916637@nixpkgs.nixlore.dev>
In-Reply-To: <185738.patch.d5fe6a062cb8@nixpkgs.nixlore.dev>
References: <185738@nixpkgs.nixlore.dev> <185738.patch.d5fe6a062cb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185738#discussion_r945916637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/writefreely/default.nix b/pkgs/applications/misc/writefreely/default.nix
> @@ -13,12 +13,37 @@ buildGoModule rec {
> [...]
> +
> +    buildPhase = ''
> +      export NODE_PATH=${nodePackages.less-plugin-clean-css}/lib/node_modules
> +      (
> +        cd less
> +        make all
> +      )
> +    '';

```suggestion
    preBuild = ''
      export NODE_PATH=${nodePackages.less-plugin-clean-css}/lib/node_modules
      cd less
    '';

    buildTarget = "all";
```
