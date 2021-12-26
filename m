From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] KiCad: 5.1.12 -> 6.0.0; and a bunch of cleanup
Date: Sun, 26 Dec 2021 04:43:30 +0000
Message-ID: <152149.rc775195048@nixpkgs.nixlore.dev>
In-Reply-To: <152149.patch.2753f7c8e172@nixpkgs.nixlore.dev>
References: <152149@nixpkgs.nixlore.dev> <152149.patch.2753f7c8e172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152149#discussion_r775195048
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
>    ++ optionals (!withScripting) [
>      "-DKICAD_SCRIPTING_WXPYTHON=OFF"
>    ]
> -  ++ optional (withNgspice) "-DKICAD_SPICE=ON"
> +  ++ optional (!withNgspice) "-DKICAD_SPICE=OFF"

An opportunity to just remove an option that never worked.
