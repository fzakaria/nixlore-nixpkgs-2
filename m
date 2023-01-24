From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fonts: reduce unneeded fetchzips
Date: Tue, 24 Jan 2023 11:32:45 +0000
Message-ID: <211447.rc1085159580@nixpkgs.nixlore.dev>
In-Reply-To: <211447.rc1085141778@nixpkgs.nixlore.dev>
References: <211447@nixpkgs.nixlore.dev> <211447.rc1085141778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211447#discussion_r1085159580
X-GitHub-Login: wegank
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

`unzip` is of course not invoked when calling `unpackFile` on tarballs. It is just pulled into `nativeBuildInputs` of `fetchurl` unconditionally.

https://github.com/NixOS/nixpkgs/blob/51ba9a5345e24a502e77d695486cb0c7b2402b36/pkgs/build-support/fetchzip/default.nix#L52
