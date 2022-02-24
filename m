From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: Move dune, ocaml and findlib to nativeBuildInputs
Date: Thu, 24 Feb 2022 20:43:47 +0000
Message-ID: <161111.rc814253875@nixpkgs.nixlore.dev>
In-Reply-To: <161111.patch.7e20e9039e7f@nixpkgs.nixlore.dev>
References: <161111@nixpkgs.nixlore.dev> <161111.patch.7e20e9039e7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161111#discussion_r814253875
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coquelicot/default.nix b/pkgs/development/coq-modules/coquelicot/default.nix
> @@ -16,8 +16,8 @@ with lib; mkCoqDerivation {
>    release."3.0.2".sha256 = "1rqfbbskgz7b1bcpva8wh3v3456sq2364y804f94sc8y5sij23nl";
>    releaseRev = v: "coquelicot-${v}";
>  
> -  nativeBuildInputs = [ which autoconf ];
> -  propagatedBuildInputs = [ ssreflect ];
> +  extraNativeBuildInputs = [ which autoconf ];
> +  extraBuildInputs = [ ssreflect ];

Library `ssreflect` must be propagated.
