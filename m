From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqitch: opt-in powerful templates
Date: Mon, 23 Jan 2023 15:10:35 +0000
Message-ID: <211809.rc1084176699@nixpkgs.nixlore.dev>
In-Reply-To: <211809.rc1082967835@nixpkgs.nixlore.dev>
References: <211809@nixpkgs.nixlore.dev> <211809.rc1082967835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211809#discussion_r1084176699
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

One thing to consider is that CPAN URLs doesn't always follow a `{Distribution}-v{Version}.tar.gz` file pattern.

In some cases the `v` is omitted, and other extensions like `.zip`, `.tgz`, `tar.bz2`, are sometimes used.

Another example I've found is the distribution `XML-Grove` version `4.6` which has the file name `KMACLEOD/XML-Grove-0.46alpha.tar.gz`


The correct URL and checksum can be retrieved using the metacpan api:

```
$ curl https://fastapi.metacpan.org/v1/release/XML-Grove
```
