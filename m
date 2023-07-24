From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indi: 1.9.8 -> 2.0.2, fix udev and libraw linking, enable Atik, Pentax and SX driver
Date: Mon, 24 Jul 2023 08:10:40 +0000
Message-ID: <243071.rc1271899829@nixpkgs.nixlore.dev>
In-Reply-To: <243071.rc1271574263@nixpkgs.nixlore.dev>
References: <243071@nixpkgs.nixlore.dev> <243071.rc1271574263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243071#discussion_r1271899829
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
> @@ -45,14 +46,24 @@ stdenv.mkDerivation rec {
> [...]
> +  ] ++ lib.optional doCheck [
> +    "-DINDI_BUILD_UNITTESTS=ON"
> +    "-DINDI_BUILD_INTEGTESTS=ON"
>    ];
>  
> +  checkInputs = [ gtest ];
> +
> +  doCheck = true;

Isn't this the default behavior already?

https://github.com/NixOS/nixpkgs/blob/d75ba3d7a2b5c4952f89f498e435cb5648c0f0cb/pkgs/stdenv/generic/make-derivation.nix#L171
