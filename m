From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indi: 1.9.8 -> 2.0.2, fix udev and libraw linking, enable Atik, Pentax and SX driver
Date: Sun, 23 Jul 2023 23:06:02 +0000
Message-ID: <243071.rc1271574263@nixpkgs.nixlore.dev>
In-Reply-To: <243071.patch.7ab6461d80a9@nixpkgs.nixlore.dev>
References: <243071@nixpkgs.nixlore.dev> <243071.patch.7ab6461d80a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243071#discussion_r1271574263
X-GitHub-Login: SuperSandro2000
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

Do we want to disable this when doing cross?
