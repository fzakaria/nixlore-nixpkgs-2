From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqitch: opt-in powerful templates
Date: Mon, 23 Jan 2023 15:13:25 +0000
Message-ID: <211809.rc1084180284@nixpkgs.nixlore.dev>
In-Reply-To: <211809.rc1082967835@nixpkgs.nixlore.dev>
References: <211809@nixpkgs.nixlore.dev> <211809.rc1082967835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211809#discussion_r1084180284
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -914,12 +914,12 @@ let
> [...]
>  
> -  AppSqitch = buildPerlModule {
> -    version = "1.1.0";
> +  AppSqitch = buildPerlModule rec {
> +    version = "1.3.1";
>      pname = "App-Sqitch";
>      src = fetchurl {
> -      url = "mirror://cpan/authors/id/D/DW/DWHEELER/App-Sqitch-v1.1.0.tar.gz";

> Is this tool used to automatically upgrade the versions of packages used in `nixpkgs`? 

Not quite yet - but you can run it against your nixpkgs checkout to update distributions. When a distribution like `Template-Toolkit` is updated, it will read the correct URL and checksums from the metacpan API, including updating the author part of the URL.
