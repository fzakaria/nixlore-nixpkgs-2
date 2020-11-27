From: "fehnomenal" <fehnomenal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ifcopenshell: init at 0.6.0b
Date: Fri, 27 Nov 2020 09:09:05 +0000
Message-ID: <99246.rc531469055@nixpkgs.nixlore.dev>
In-Reply-To: <99246.rc531232996@nixpkgs.nixlore.dev>
References: <99246@nixpkgs.nixlore.dev> <99246.rc531232996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99246#discussion_r531469055
X-GitHub-Login: fehnomenal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ifcopenshell/default.nix b/pkgs/development/python-modules/ifcopenshell/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  cmakeFlags = [
> +    "-DOCC_INCLUDE_DIR=${opencascade-occt}/include/opencascade"
> +    "-DOCC_LIBRARY_DIR=${opencascade-occt}/lib"
> +    "-DOPENCOLLADA_INCLUDE_DIR=${opencollada}/include/opencollada"
> +    "-DOPENCOLLADA_LIBRARY_DIR=${opencollada}/lib/opencollada"
> +    "-DSWIG_EXECUTABLE=${swig}/bin/swig"
> +    "-DLIBXML2_INCLUDE_DIR=${libxml2.dev}/include/libxml2"
> +    "-DLIBXML2_LIBRARIES=${libxml2.out}/lib/libxml2.so"

I used `if stdenv.isDarwin then "libxml2.dylib" else "libxml2.so"` which I could test under linux and hopefully works with darwin.
