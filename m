From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Cimg lockstep
Date: Sun, 30 Apr 2023 02:05:51 +0000
Message-ID: <228986.rc1181151887@nixpkgs.nixlore.dev>
In-Reply-To: <228986.rc1181150709@nixpkgs.nixlore.dev>
References: <228986@nixpkgs.nixlore.dev> <228986.rc1181150709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228986#discussion_r1181151887
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/gmic-qt/default.nix b/pkgs/tools/graphics/gmic-qt/default.nix
> @@ -77,18 +80,22 @@ stdenv.mkDerivation rec {
> [...]
> -  cmakeFlags = [
> -    "-DGMIC_QT_HOST=${if variant == "standalone" then "none" else variant}"
> -    "-DENABLE_SYSTEM_GMIC=ON"
> -    "-DENABLE_DYNAMIC_LINKING=ON"
> -  ];
> +  preConfigure = ''
> +    cd gmic-qt
> +  '';

It is a bit subjective. 

`sourceRoot` is not reliable, because it depends on the previous `sourceRoot`, and it is opaquely determined by the fetcher.
Some like fetchurl create `${pname}-${version}`, others like fetchzip use `source`. And any future change on the internals of those fetchers can break this.

Indeed a similar thing occurred a short time ago: many `data/fonts` changed from using `fetchzip` internal machinery to using the good old `stdenv`, because `fetchzip` changed internally.

Because of it, I prefer to `cd` to the desired directory instead.
