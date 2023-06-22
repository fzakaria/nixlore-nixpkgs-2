From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tkinter: fix runtime error on darwin
Date: Thu, 22 Jun 2023 11:07:01 +0000
Message-ID: <239173.rc1238374752@nixpkgs.nixlore.dev>
In-Reply-To: <239173.patch.82e6dcefb978@nixpkgs.nixlore.dev>
References: <239173@nixpkgs.nixlore.dev> <239173.patch.82e6dcefb978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239173#discussion_r1238374752
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -377,6 +377,9 @@ in with passthru; stdenv.mkDerivation {
>    '' + optionalString stdenv.isDarwin ''
>      # Override the auto-detection in setup.py, which assumes a universal build
>      export PYTHON_DECIMAL_WITH_MACHINE=${if stdenv.isAarch64 then "uint128" else "x64"}
> +  '' + optionalString (stdenv.isDarwin && x11Support && pythonAtLeast "3.11") ''
> +    export TCLTK_LIBS="-L${tcl}/lib -L${tk}/lib -ltcl8.6 -ltk8.6"

The version number should not be hardcoded.
