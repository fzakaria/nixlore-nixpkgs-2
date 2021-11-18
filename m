From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pdftotext: fix build on darwin
Date: Thu, 18 Nov 2021 20:34:08 +0000
Message-ID: <146519.rc752605119@nixpkgs.nixlore.dev>
In-Reply-To: <146519.rc752601399@nixpkgs.nixlore.dev>
References: <146519@nixpkgs.nixlore.dev> <146519.rc752601399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146519#discussion_r752605119
X-GitHub-Login: smancill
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

Thanks, I didn't know about those helper functions.

Updated in latest force-push.
