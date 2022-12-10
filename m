From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib2geom: fix tests on i686
Date: Sat, 10 Dec 2022 15:35:33 +0000
Message-ID: <204868.rc1045099352@nixpkgs.nixlore.dev>
In-Reply-To: <204868.patch.0927d7e88936@nixpkgs.nixlore.dev>
References: <204868@nixpkgs.nixlore.dev> <204868.patch.0927d7e88936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204868#discussion_r1045099352
X-GitHub-Login: jtojnar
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

This should be a list. Also why not use `fetchpatch`?
