From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump wmii_hg and libixp_hg
Date: Mon, 25 Apr 2022 22:39:50 +0000
Message-ID: <170259.rc858079916@nixpkgs.nixlore.dev>
In-Reply-To: <170259.patch.ec2c6af0f1a5@nixpkgs.nixlore.dev>
References: <170259@nixpkgs.nixlore.dev> <170259.patch.ec2c6af0f1a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170259#discussion_r858079916
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wmii-hg/default.nix b/pkgs/applications/window-managers/wmii-hg/default.nix
> @@ -29,16 +43,27 @@ stdenv.mkDerivation rec {
>      EOF
>    '';
>  
> -  nativeBuildInputs = [ pkg-config unzip ];
> -  buildInputs = [ libixp_hg txt2tags dash python2 which
> -                  libX11 libXrender libXext libXinerama libXrandr libXft ];
> +  postInstall = ''
> +    rm -rf $out/lib/python* $out/etc/wmii-hg/python

Please add a comment why we do this.
