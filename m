From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kristall: fix build on darwin
Date: Fri, 19 Nov 2021 06:55:54 +0000
Message-ID: <146531.rc752903244@nixpkgs.nixlore.dev>
In-Reply-To: <146531.rc752886997@nixpkgs.nixlore.dev>
References: <146531@nixpkgs.nixlore.dev> <146531.rc752886997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146531#discussion_r752903244
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/kristall/default.nix b/pkgs/applications/networking/browsers/kristall/default.nix
> @@ -1,31 +1,44 @@
> [...]
> +    rev = "V${version}";
>      sha256 = "07nf7w6ilzs5g6isnvsmhh4qa1zsprgjyf0zy7rhpx4ikkj8c8zq";
>    };
> 
> -  buildInputs = [ qtbase qtmultimedia ];
> +  postPatch = lib.optionalString stdenv.cc.isClang ''
> +    sed -i '1i #include <errno.h>' src/browsertab.cpp
> +  '';

There are ~400 commits after V0.3, it maybe already fixed...
