From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kristall: fix build on darwin
Date: Fri, 19 Nov 2021 06:15:02 +0000
Message-ID: <146531.rc752886997@nixpkgs.nixlore.dev>
In-Reply-To: <146531.patch.e40599d46b5e@nixpkgs.nixlore.dev>
References: <146531@nixpkgs.nixlore.dev> <146531.patch.e40599d46b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146531#discussion_r752886997
X-GitHub-Login: jonringer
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

not a blocker for this PR, but we should probably create an issue upstream, and then they can use some directives to optionally include this.
