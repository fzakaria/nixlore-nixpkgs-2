From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIS: random bumps
Date: Tue, 17 Aug 2021 21:32:36 +0000
Message-ID: <124299.rc690738432@nixpkgs.nixlore.dev>
In-Reply-To: <124299.patch.1ec7d100efd2@nixpkgs.nixlore.dev>
References: <124299@nixpkgs.nixlore.dev> <124299.patch.1ec7d100efd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124299#discussion_r690738432
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
> @@ -11,19 +20,34 @@ stdenv.mkDerivation rec {
> [...]
> +    substituteInPlace CMakeLists.txt \
> +      --replace "MAJOR 7 MINOR 2 PATCH 0" "MAJOR 7 MINOR 2 PATCH 1"
> +  '';
> +
>    outputs = [ "out" "dev"];
>  
> -  nativeBuildInputs = [ pkg-config autoreconfHook ];
> +  nativeBuildInputs = [ cmake pkg-config ];

@dotlambda pkg-config file (proj.pc) not installed when using CMake (fixed in 8.0.0, https://github.com/OSGeo/PROJ/pull/2547). That's problem, since proj is used by many projects (and out of nixpkgs) and many of them use pkg-config, not cmake.
