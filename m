From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrcode: build on darwin
Date: Wed, 27 Jan 2021 16:06:48 +0000
Message-ID: <110946.rc565433757@nixpkgs.nixlore.dev>
In-Reply-To: <110946.patch.2426da9b0e95@nixpkgs.nixlore.dev>
References: <110946@nixpkgs.nixlore.dev> <110946.patch.2426da9b0e95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110946#discussion_r565433757
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/qrcode/default.nix b/pkgs/tools/graphics/qrcode/default.nix
> @@ -13,6 +13,8 @@ stdenv.mkDerivation {
>  
>    NIX_CFLAGS_COMPILE = "-Wno-error=unused-result";
>  
> +  makeFlags = [ "CC=cc" ];

This fixes cross-compiling as well:

```suggestion
  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
```
