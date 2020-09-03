From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: nodejs: Update override example to use overlays
Date: Thu, 03 Sep 2020 09:22:07 +0000
Message-ID: <96963.rc482835362@nixpkgs.nixlore.dev>
In-Reply-To: <96963.rc482807083@nixpkgs.nixlore.dev>
References: <96963@nixpkgs.nixlore.dev> <96963.rc482807083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96963#discussion_r482835362
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/node.section.md b/doc/languages-frameworks/node.section.md
> @@ -25,12 +25,13 @@ build system it uses. Here are some examples:
> [...]
> -requires `node-gyp-build`, so we override its expression in `default.nix`:
> +requires `node-gyp-build`, so [we override](https://github.com/NixOS/nixpkgs/blob/32f5e5da4a1b3f0595527f5195ac3a91451e9b56/pkgs/development/node-packages/default.nix#L37-L40) its expression in [`default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/default.nix):
>  
>  ```nix
> -dat = nodePackages.dat.override (oldAttrs: {
> -  buildInputs = oldAttrs.buildInputs ++ [ nodePackages.node-gyp-build ];
> -});
> +    dat = super.dat.override {

Apparently no. You can see all other overrides (using `override`) at https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/default.nix .
