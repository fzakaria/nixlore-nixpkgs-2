From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyxbe: init at 0.0.2, python3Packages.angr: init at 9.0.5739
Date: Mon, 29 Mar 2021 12:02:01 +0000
Message-ID: <112434.rc603234798@nixpkgs.nixlore.dev>
In-Reply-To: <112434.patch.2515b599ebbb@nixpkgs.nixlore.dev>
References: <112434@nixpkgs.nixlore.dev> <112434.patch.2515b599ebbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112434#discussion_r603234798
X-GitHub-Login: SuperSandro2000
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

```suggestion
      --replace "CC=gcc" "CC=${stdenv.cc.targetPrefix}cc"
```
otherwise it will probably not match.
