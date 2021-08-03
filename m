From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shutter: 0.94.3 -> 0.97
Date: Tue, 03 Aug 2021 20:52:14 +0000
Message-ID: <132565.rc682093904@nixpkgs.nixlore.dev>
In-Reply-To: <132565.patch.73a54fec429f@nixpkgs.nixlore.dev>
References: <132565@nixpkgs.nixlore.dev> <132565.patch.73a54fec429f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132565#discussion_r682093904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -9008,6 +9008,20 @@ let
>      };
>    };
>  
> +  GooCanvas2CairoTypes = buildPerlPackage {
> +    pname = "GooCanvas2-CairoTypes";
> +    version = "0.001";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/A/AS/ASOKOLOV/GooCanvas2-CairoTypes-0.001.tar.gz";

```suggestion
  GooCanvas2CairoTypes = buildPerlPackage rec {
    pname = "GooCanvas2-CairoTypes";
    version = "0.001";
    src = fetchurl {
      url = "mirror://cpan/authors/id/A/AS/ASOKOLOV/GooCanvas2-CairoTypes-${version}.tar.gz";
```
