From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqitch: opt-in powerful templates
Date: Tue, 31 Jan 2023 13:15:11 +0000
Message-ID: <211809.rc1091909706@nixpkgs.nixlore.dev>
In-Reply-To: <211809.rc1082967835@nixpkgs.nixlore.dev>
References: <211809@nixpkgs.nixlore.dev> <211809.rc1082967835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211809#discussion_r1091909706
X-GitHub-Login: johnrichardrinehart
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

> One thing to consider is that CPAN URLs doesn't always follow a {Distribution}-v{Version}.tar.gz file pattern.
> In some cases the v is omitted, and other extensions like .zip, .tgz, tar.bz2, are sometimes used.
> Another example I've found is the distribution XML-Grove version 4.6 which has the file name KMACLEOD/XML-Grove-0.46alpha.tar.gz

Yeah, that's kind of annoying. I took care to consider this when re-writing these URLs and made sure all packages would build.

> The correct URL and checksum can be retrieved using the metacpan api:

Oh, that's a cool tool. I checked against both of these changes and we look good:
```bash
$ for pkg in "App-Sqitch" "Template-Toolkit"; do curl -s https://fastapi.metacpan.org/v1/release/$pkg | jq .download_url; done
"https://cpan.metacpan.org/authors/id/D/DW/DWHEELER/App-Sqitch-v1.3.1.tar.gz"
"https://cpan.metacpan.org/authors/id/A/AB/ABW/Template-Toolkit-3.101.tar.gz"
```
