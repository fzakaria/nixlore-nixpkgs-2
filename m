From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-modules: fix R packages
Date: Fri, 20 Aug 2021 11:18:43 +0000
Message-ID: <128735.rc692868454@nixpkgs.nixlore.dev>
In-Reply-To: <128735.patch.174c5e166e2e@nixpkgs.nixlore.dev>
References: <128735@nixpkgs.nixlore.dev> <128735.patch.174c5e166e2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128735#discussion_r692868454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -338,12 +340,14 @@ let
>      seqinr = [ pkgs.zlib.dev ];
>      seqminer = [ pkgs.zlib.dev pkgs.bzip2 ];
>      sf = [ pkgs.gdal pkgs.proj pkgs.geos ];
> +    terra = [ pkgs.gdal pkgs.proj pkgs.geos ];

```suggestion
    terra = with pkgs; [ gdal proj geos ];
```
