From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wimlib: 1.13.2 -> 1.13.3
Date: Wed, 10 Mar 2021 08:09:08 +0000
Message-ID: <115720.rc591186983@nixpkgs.nixlore.dev>
In-Reply-To: <115720.patch.881c8afd853e@nixpkgs.nixlore.dev>
References: <115720@nixpkgs.nixlore.dev> <115720.patch.881c8afd853e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115720#discussion_r591186983
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/wimlib/default.nix b/pkgs/tools/archivers/wimlib/default.nix
> @@ -8,15 +8,15 @@
> [...]
>  
>    nativeBuildInputs = [ pkg-config makeWrapper ];
>    buildInputs = [ openssl fuse libxml2 ntfs3g ];
>  
>    src = fetchurl {
>      url = "https://wimlib.net/downloads/${pname}-${version}.tar.gz";
> -    sha256 = "0id9ym3hzij4kpdrk0sz3ijxp5r0z1md5jch83pml9hdy1zbx5bj";
> +    sha256 = "sha256-igdB0H2TFHNbBAzqYWj22vGsHHLTUNcD8oaxGBNd+n4=";

Please don't use the the new style of hashes just yet. The attribute is called `sha256` thus we should pass a base32 sha256 sum instead of the SRI style hash. Does this even work in our min version Nix?
