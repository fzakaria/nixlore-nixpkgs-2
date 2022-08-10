From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writefreely: refactor, nixos/writefreely: init
Date: Wed, 10 Aug 2022 01:29:03 +0000
Message-ID: <185738.rc941929299@nixpkgs.nixlore.dev>
In-Reply-To: <185738.patch.d5fe6a062cb8@nixpkgs.nixlore.dev>
References: <185738@nixpkgs.nixlore.dev> <185738.patch.d5fe6a062cb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185738#discussion_r941929299
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/writefreely/default.nix b/pkgs/applications/misc/writefreely/default.nix
> @@ -13,10 +13,19 @@ buildGoModule rec {
> [...]
> +  nativeBuildInputs = [ go-bindata lessc ];
>  
>    preBuild = ''
>      make assets
> +    export NODE_PATH=${nodePackages.less-plugin-clean-css}/lib/node_modules
> +    cd less/
> +    make all
> +    cd ..

a better pattern for this would be to use subshells:
```suggestion
    (
      cd less
      make all
    )
```
