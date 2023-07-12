From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Wed, 12 Jul 2023 11:42:11 +0000
Message-ID: <243050.rc1261054790@nixpkgs.nixlore.dev>
In-Reply-To: <243050.patch.c944da85cdf2@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.patch.c944da85cdf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1261054790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libretranslate/default.nix b/pkgs/development/python-modules/libretranslate/default.nix
> @@ -83,6 +84,20 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "libretranslate" ];
>  
> +  passthru = {
> +    static-compressed = pkgs.runCommand "libretranslate-data-compressed" {
> +      nativeBuildInputs = [ pkgs.brotli pkgs.xorg.lndir ];

```suggestion
      nativeBuildInputs = with pkgs; [ brotli xorg.lndir ];
```
