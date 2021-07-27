From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/package-management: replace name with pname&version
Date: Tue, 27 Jul 2021 19:55:54 +0000
Message-ID: <131718.rc677756087@nixpkgs.nixlore.dev>
In-Reply-To: <131718.patch.eb48ac909a5c@nixpkgs.nixlore.dev>
References: <131718@nixpkgs.nixlore.dev> <131718.patch.eb48ac909a5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131718#discussion_r677756087
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/disnix/disnixos/default.nix b/pkgs/tools/package-management/disnix/disnixos/default.nix
> @@ -1,10 +1,11 @@
> [...]
> -  name = "disnixos-0.9.1";
> +stdenv.mkDerivation rec {
> +  pname = "disnixos";
> +  version = "0.9.1";
>  
>    src = fetchurl {
> -    url = "https://github.com/svanderburg/disnixos/releases/download/disnixos-0.9.1/disnixos-0.9.1.tar.gz";
> +    url = "https://github.com/svanderburg/disnixos/releases/download/disnixos-${version}/disnixos-${version}.tar.gz";

aybe you can also use ${pname} in the URL?
