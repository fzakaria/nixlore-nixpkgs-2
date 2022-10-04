From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tipa: rename name to pname&version
Date: Tue, 04 Oct 2022 13:54:03 +0000
Message-ID: <192722.rc986898085@nixpkgs.nixlore.dev>
In-Reply-To: <192722.patch.5080c2c57404@nixpkgs.nixlore.dev>
References: <192722@nixpkgs.nixlore.dev> <192722.patch.5080c2c57404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192722#discussion_r986898085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/tipa/default.nix b/pkgs/data/fonts/tipa/default.nix
> @@ -1,10 +1,11 @@
> [...]
> -  name = "tipa-1.3";
> +stdenv.mkDerivation rec {
> +  pname = "tipa";
> +  version = "1.3";
>  
>    src = fetchurl {
> -    url = "mirror://debian/pool/main/t/tipa/tipa_1.3.orig.tar.gz";
> +    url = "mirror://debian/pool/main/t/tipa/${pname}_${version}.orig.tar.gz";

Please try to substitute as little as possible from the URL to keep complexity of download URLs low.
