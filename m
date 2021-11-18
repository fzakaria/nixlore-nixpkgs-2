From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pdftotext: fix build on darwin
Date: Thu, 18 Nov 2021 20:28:03 +0000
Message-ID: <146519.rc752601399@nixpkgs.nixlore.dev>
In-Reply-To: <146519.patch.a99b17ba2efa@nixpkgs.nixlore.dev>
References: <146519@nixpkgs.nixlore.dev> <146519.patch.a99b17ba2efa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146519#discussion_r752601399
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdftotext/default.nix b/pkgs/development/python-modules/pdftotext/default.nix
> @@ -9,6 +9,11 @@ buildPythonPackage rec {
>      sha256 = "a067c121654917ecbe07fbd71c807c34bbdb1ea029e269ddd11925ee7e191d3f";
>    };
>  
> +  postPatch = lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace setup.py \
> +        --replace '= brew_poppler_include()' '= "${poppler}/include", "${poppler}/lib"'

Just to make it a bit more multi-output resistant 
```suggestion
        --replace '= brew_poppler_include()' '= "${lib.getDev poppler}/include", "${lib.getLib poppler}/lib"'
```
