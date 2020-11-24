From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcms: Fix fetch URL
Date: Tue, 24 Nov 2020 01:04:31 +0000
Message-ID: <103674.rc529095779@nixpkgs.nixlore.dev>
In-Reply-To: <103674.patch.25334ec80362@nixpkgs.nixlore.dev>
References: <103674@nixpkgs.nixlore.dev> <103674.patch.25334ec80362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103674#discussion_r529095779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lcms/default.nix b/pkgs/development/libraries/lcms/default.nix
> @@ -1,10 +1,11 @@
> [...]
> -  name = "lcms-1.19";
> +stdenv.mkDerivation rec {
> +  pname = "lcms";
> +  version = "1.19";
>  
>    src = fetchurl {
> -    url = "http://www.littlecms.com/lcms-1.19.tar.gz";
> +    url = "https://downloads.sourceforge.net/project/${pname}/${pname}/${version}/${pname}-${version}.tar.gz";

If it works the format should be: ``mirror://sourceforge/lcms/${pname}-${version}.tar.gz";``.
