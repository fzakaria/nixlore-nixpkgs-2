From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Thu, 05 Nov 2020 18:17:46 +0000
Message-ID: <102613.rc518265183@nixpkgs.nixlore.dev>
In-Reply-To: <102613.patch.f9463e3b3279@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev> <102613.patch.f9463e3b3279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#discussion_r518265183
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
> @@ -19,7 +19,8 @@ buildPythonPackage rec {
>    nativeBuildInputs = [ pkgconfig meson ninja gobject-introspection ];
>    buildInputs = [ glib gobject-introspection ]
>                   ++ stdenv.lib.optionals stdenv.isDarwin [ which ncurses ];
> -  requiredPythonModules = [ pycairo cairo ];
> +  propagatedBuildInputs = [ cairo ];

@jtojnar should we propagate this dep you think? I prefer to avoid it, but did it now just to be safe
