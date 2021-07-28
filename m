From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/package-management: replace name with pname&version
Date: Wed, 28 Jul 2021 11:12:17 +0000
Message-ID: <131718.rc678203853@nixpkgs.nixlore.dev>
In-Reply-To: <131718.rc677756168@nixpkgs.nixlore.dev>
References: <131718@nixpkgs.nixlore.dev> <131718.rc677756168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131718#discussion_r678203853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/disnix/default.nix b/pkgs/tools/package-management/disnix/default.nix
> @@ -1,10 +1,11 @@
> [...]
> -  name = "disnix-0.10.1";
> +stdenv.mkDerivation rec {
> +  pname = "disnix";
> +  version = "0.10.1";
>  
>    src = fetchurl {
> -    url = "https://github.com/svanderburg/disnix/releases/download/disnix-0.10.1/disnix-0.10.1.tar.gz";
> +    url = "https://github.com/svanderburg/disnix/releases/download/disnix-${version}/disnix-${version}.tar.gz";

We shouldn't substitute pname everywhere. This makes pname normalization harder than necessary and is also coincidence.
