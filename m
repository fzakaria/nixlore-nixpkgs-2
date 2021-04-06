From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyxbe: init at 0.0.2, python3Packages.angr: init at 9.0.5739
Date: Tue, 06 Apr 2021 14:24:45 +0000
Message-ID: <112434.rc607897761@nixpkgs.nixlore.dev>
In-Reply-To: <112434.rc603234798@nixpkgs.nixlore.dev>
References: <112434@nixpkgs.nixlore.dev> <112434.rc603234798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112434#discussion_r607897761
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvex/default.nix b/pkgs/development/python-modules/pyvex/default.nix
> @@ -26,6 +26,11 @@ buildPythonPackage rec {
>      pycparser
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace pyvex_c/Makefile \
> +      --replace "CC=${stdenv.cc.targetPrefix}gcc" "CC=${stdenv.cc.targetPrefix}cc"

Yes, that wouldn't match.
