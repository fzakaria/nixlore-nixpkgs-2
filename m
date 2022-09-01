From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.python310Packages.ifcopenshell: Out-of-date 210410 -> Latest Version.
Date: Thu, 01 Sep 2022 14:16:21 +0000
Message-ID: <188049.c1234345471@nixpkgs.nixlore.dev>
In-Reply-To: <188049@nixpkgs.nixlore.dev>
References: <188049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188049#issuecomment-1234345471
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, it builds & use fine on Nix-Darwin.
NixOS is, as the first mentioned problem,
I'm not sure how import (use) works since it's built... but building now anyway.
I posted the latest code below, can anyone test it and change nixpkgs to make it work on NixOS as well?

On nixos,
  This error occurs as a result of importing the latest version of the Python module.
```ShellSession
$ python
Python 3.10.6 (main, Aug  1 2022, 20:38:21) [GCC 11.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import ifcopenshell

Traceback (most recent call last):
  File "/nix/store/qfn7q2m9zp2b1la796qhmgbmkvczi120-python3-3.10.6-env/lib/python3.10/site-packages/ifcopenshell/ifcopenshell_wrapper.py", line 14, in swig_import_helper
    return importlib.import_module(mname)
  File "/nix/store/c1vb2z3c64i0sd92iz7fv0lb720qcvhb-python3-3.10.6/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 674, in _load_unlocked
  File "<frozen importlib._bootstrap>", line 571, in module_from_spec
  File "<frozen importlib._bootstrap_external>", line 1176, in create_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
ImportError: libTKernel.so.7: cannot open shared object file: No such file or directory

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/qfn7q2m9zp2b1la796qhmgbmkvczi120-python3-3.10.6-env/lib/python3.10/site-packages/ifcopenshell/__init__.py", line 54, in <module>
    from . import ifcopenshell_wrapper
  File "/nix/store/qfn7q2m9zp2b1la796qhmgbmkvczi120-python3-3.10.6-env/lib/python3.10/site-packages/ifcopenshell/ifcopenshell_wrapper.py", line 17, in <module>
    _ifcopenshell_wrapper = swig_import_helper()
  File "/nix/store/qfn7q2m9zp2b1la796qhmgbmkvczi120-python3-3.10.6-env/lib/python3.10/site-packages/ifcopenshell/ifcopenshell_wrapper.py", line 16, in swig_import_helper
    return importlib.import_module('_ifcopenshell_wrapper')
  File "/nix/store/c1vb2z3c64i0sd92iz7fv0lb720qcvhb-python3-3.10.6/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
ModuleNotFoundError: No module named '_ifcopenshell_wrapper'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/qfn7q2m9zp2b1la796qhmgbmkvczi120-python3-3.10.6-env/lib/python3.10/site-packages/ifcopenshell/__init__.py", line 62, in <module>
    raise ImportError("IfcOpenShell not built for '%s'" % python_distribution)
ImportError: IfcOpenShell not built for 'linux/64bit/python3.10'
```
@xaverdh  @SuperSandro2000  @Mindavi  @Profpatsch  @ju1m  @alyssais  @wamserma  @fehnomenal

Help me. Sorry & Thanks.

my nix code:

    IFCOPENSHELL = let
      cgal = stdenv.mkDerivation rec {
        pname = "cgal";
        version = "master";
        src = inputs.cgal;
        buildInputs = [ boost gmp mpfr ];
        nativeBuildInputs = [ cmake ];
        doCheck = false;
      };
    in with python310Packages;
    # if stdenv.isDarwin then (
      buildPythonPackage rec {
      pname = "ifcopenshell";
      format = "other";
      version = "master";
      src = inputs.ifcopenshell;
      # version = if stdenv.isDarwin then "master" else "220817";
      # src = if stdenv.isDarwin then inputs.ifcopenshell else fetchFromGitHub {
      #   owner  = "IfcOpenShell";
      #   repo   = "IfcOpenShell";
      #   fetchSubmodules = true;
      #   rev    = "blenderbim-${version}";
      #   sha256 = "sha256-051c7igcrlmsQjgJt8a/ZszZolrkZOooItT8qMpyqyE="; # 220817
      # };
      doCheck = false;
      buildInputs = [
        cmake libiconv swig libaec mpfr icu pcre libxml2 boost174 cgal ftgl gcc python310
        opencascade-occt # <------ add !
      ] ++ (if stdenv.isDarwin then [] else [
        stdenv.cc.cc.lib
        cython numpy python-dateutil pytz
      ]);
      propagatedBuildInputs = buildInputs;
      nativeBuildInputs = buildInputs;
      enableParallelBuilding = true;
      dontUsePytestXdist = true; # don't max out build cores, it breaks tests
      preConfigure = ''
        cd cmake
      '';
        # mkdir -pv $out/bin
        # mkdir -pv $out/lib/python3.10/site-packages/ifcopenshell
        # mkdir -pv $out/${python310.sitePackages}/ifcopenshell
      PYTHONUSERBASE=".";
      cmakeFlags = [
        "-DOPENCOLLADA_INCLUDE_DIR=${opencollada}/include/opencollada"
        "-DOPENCOLLADA_LIBRARY_DIR=${opencollada}/lib/opencollada"
        # -DPCRE_LIBRARY_DIR=/usr/lib/x86_64-linux-gnu/
        "-DCGAL_INCLUDE_DIR=${lib.getDev cgal}/include"
        "-DGMP_LIBRARY_DIR=${gmp}/lib"
        "-DMPFR_LIBRARY_DIR=${mpfr}/lib"
        "-DGMP_INCLUDE_DIR=${gmp.dev}/include"
        "-DHDF5_SUPPORT=OFF"

        "-DUSERSPACE_PYTHON_PREFIX=ON"
        "-DOCC_INCLUDE_DIR=${opencascade-occt}/include/opencascade"
        "-DOCC_LIBRARY_DIR=${opencascade-occt}/lib"
        # "-DCOLLADA_SUPPORT=0"
        "-DSWIG_EXECUTABLE=${swig}/bin/swig"
        "-DLIBXML2_INCLUDE_DIR=${libxml2.dev}/include/libxml2"
        "-DLIBXML2_LIBRARY=${libxml2.out}/lib/libxml2${stdenv.hostPlatform.extensions.sharedLibrary}"  # <---------- changed
        # ---------------------
        # "-DCGAL_INCLUDE_DIR=${if stdenv.isDarwin then lib.getDev CGAL else lib.getDev cgal}/include"
        "-DBoost_INCLUDE_DIR=${lib.getDev boost174}/include"
        "-DBoost_LIBRARY_DIR=${lib.getDev boost174}/lib"
      ];
      # postInstall = ''
      # '';
    };
