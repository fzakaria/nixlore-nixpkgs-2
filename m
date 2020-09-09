From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: fix aarch64 build
Date: Wed, 09 Sep 2020 15:55:40 +0000
Message-ID: <97339.rc485722397@nixpkgs.nixlore.dev>
In-Reply-To: <97339.patch.f7e0ff0f3533@nixpkgs.nixlore.dev>
References: <97339@nixpkgs.nixlore.dev> <97339.patch.f7e0ff0f3533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97339#discussion_r485722397
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flashrom/default.nix b/pkgs/tools/misc/flashrom/default.nix
> @@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
>      sha256 = "0ax4kqnh7kd3z120ypgp73qy1knz47l6qxsqzrfkd97mh5cdky71";
>    };
>  
> +  mesonFlags = lib.optional stdenv.isAarch64 [ "-Dpciutils=false" ];

Nitpick: I think this is better either as `optionals` or without the brackets.
