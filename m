From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ifcopenshell out of date
Date: Mon, 13 Dec 2021 06:10:44 +0000
Message-ID: <150504.c992140384@nixpkgs.nixlore.dev>
In-Reply-To: <150504@nixpkgs.nixlore.dev>
References: <150504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150504#issuecomment-992140384
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
buildPythonPackage rec {
      pname = "ifcopenshell"; # nix-prefetch-github IfcOpenShell IfcOpenShell
      version = "211211"; # https://github.com/IfcOpenShell/IfcOpenShell/releases
      format = "other";
      src = fetchFromGitHub {
        owner  = "IfcOpenShell";
        repo   = "IfcOpenShell";
        rev    = "blenderbim-${version}";
        fetchSubmodules = true;
        sha256 = "ytBIYwM5svRgJPDg9ZNhCVq/UmLgWka1my2Ersdz4K0=";
      };
      buildInputs = [
        python39 cmake gcc10 icu pcre libiconv swig setuptools libaec ftgl
        boost175
        # cgal opencascade-occt opencollada gmp  mpfr libxml2.dev
      ];
      nativeBuildInputs = buildInputs;      
      preConfigure = ''
        cd cmake
      '';
      PYTHONUSERBASE=".";
      cmakeFlags = [
        "-DOCC_INCLUDE_DIR=${opencascade-occt}/include/opencascade"
        "-DOCC_LIBRARY_DIR=${opencascade-occt}/lib"
        "-DOPENCOLLADA_INCLUDE_DIR=${opencollada}/include/opencollada"
        "-DOPENCOLLADA_LIBRARY_DIR=${opencollada}/lib/opencollada"
        "-DGMP_LIBRARY_DIR=${gmp}/lib"
        "-DCGAL_INCLUDE_DIR=${lib.getDev cgal}/include/CGAL"                
        "-DMPFR_LIBRARY_DIR=${mpfr}/lib"
        "-DUSERSPACE_PYTHON_PREFIX=ON"
        "-DLIBXML2_INCLUDE_DIR=${libxml2.dev}/include/libxml2"
        "-DLIBXML2_LIBRARIES=${libxml2.out}/lib/libxml2${stdenv.hostPlatform.extensions.sharedLibrary}"
        "-DBoost_INCLUDE_DIR=${lib.getDev boost175}/include"
        "-DBoost_LIBRARY_DIR=${lib.getDev boost175}/lib"        
      ];
    };
```
