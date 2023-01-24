From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fonts: reduce unneeded fetchzips
Date: Tue, 24 Jan 2023 11:16:52 +0000
Message-ID: <211447.rc1085141778@nixpkgs.nixlore.dev>
In-Reply-To: <211447.patch.1c2523b74985@nixpkgs.nixlore.dev>
References: <211447@nixpkgs.nixlore.dev> <211447.patch.1c2523b74985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211447#discussion_r1085141778
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/arphic/default.nix b/pkgs/data/fonts/arphic/default.nix
> @@ -1,22 +1,33 @@
> [...]
> +{
> +  arphic-ukai = stdenvNoCC.mkDerivation rec {
> +    pname = "arphic-ukai";
> +    inherit version;
>  
> -    url = "mirror://ubuntu/pool/main/f/fonts-arphic-ukai/fonts-arphic-ukai_${version}.orig.tar.bz2";
> +    src = fetchurl {
> +      url = "mirror://ubuntu/pool/main/f/fonts-${pname}/fonts-${pname}_${version}.orig.tar.bz2";

How exactly unzip is invoked when the fetcher is a `.tar.bz2`?
