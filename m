From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bmake: add setupHook
Date: Wed, 14 Apr 2021 12:50:10 +0000
Message-ID: <119271.rc613217176@nixpkgs.nixlore.dev>
In-Reply-To: <119271.patch.dca8d4d35334@nixpkgs.nixlore.dev>
References: <119271@nixpkgs.nixlore.dev> <119271.patch.dca8d4d35334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119271#discussion_r613217176
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfsm/default.nix b/pkgs/development/libraries/libfsm/default.nix
> @@ -22,11 +22,8 @@ stdenv.mkDerivation rec {
> [...]
>    # cases.) it's unclear exactly what should be done if we want those flags,
>    # but the defaults work fine.
> -  buildPhase = "PREFIX=$out bmake -r -j$NIX_BUILD_CORES";
> -  installPhase = ''
> -    PREFIX=$out bmake -r install
> -    runHook postInstall
> -  '';
> +  make = "bmake";

I've never seen this before, but apparently there's some mention of `$make` elsewhere for use in FreeBSD's builders? Not that this necessarily should hold this back, but if you know the specifics it would be interesting.
