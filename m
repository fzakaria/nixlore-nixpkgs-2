From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cocotb: unbreak on Darwin
Date: Sun, 26 Jun 2022 03:52:58 +0000
Message-ID: <178918.rc906751366@nixpkgs.nixlore.dev>
In-Reply-To: <178918.patch.ccde57bd8ae6@nixpkgs.nixlore.dev>
References: <178918@nixpkgs.nixlore.dev> <178918.patch.ccde57bd8ae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178918#discussion_r906751366
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cocotb/default.nix b/pkgs/development/python-modules/cocotb/default.nix
> @@ -40,7 +40,16 @@ buildPythonPackage rec {
> [...]
>      # remove circular dependency cocotb-bus from setup.py
>      substituteInPlace setup.py --replace "'cocotb-bus<1.0'" ""
> -  '';
> +  '' + (if stdenv.isDarwin then ''
> +    # disable lto on darwin
> +    # https://github.com/NixOS/nixpkgs/issues/19098
> +    substituteInPlace cocotb_build_libs.py --replace "-flto" ""
> +  '' else "");

nitpick
```suggestion
  '' + lib.optionalString stdenv.isDarwin ''
    # disable lto on darwin
    # https://github.com/NixOS/nixpkgs/issues/19098
    substituteInPlace cocotb_build_libs.py --replace "-flto" ""
  '';
```
