From: "sg2002" <sg2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib2geom: fix tests on i686
Date: Mon, 12 Dec 2022 14:41:22 +0000
Message-ID: <204868.rc1045911733@nixpkgs.nixlore.dev>
In-Reply-To: <204868.rc1045099352@nixpkgs.nixlore.dev>
References: <204868@nixpkgs.nixlore.dev> <204868.rc1045099352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204868#discussion_r1045911733
X-GitHub-Login: sg2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lib2geom/default.nix b/pkgs/development/libraries/lib2geom/default.nix
> @@ -25,6 +25,10 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-SNo5YT7o29zdxkHLuy9MT88qBg/U1Wwa3BWShF5ACTc=";
>    };
>  
> +  # Fixed upstream, remove when the new version releases:
> +  # https://gitlab.com/inkscape/lib2geom/-/issues/49
> +  patches = ./expect-double-eq-in-choose-test.patch;

Right, so I saw this "no list when it's just one patch" in some other package and thought it's the acceptable way... And fetchpatch always seems like too much dark magic...

Thanks, reworked as suggested.
