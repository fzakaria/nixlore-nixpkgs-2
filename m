From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ifcopenshell: init at 0.6.0b
Date: Thu, 26 Nov 2020 21:46:00 +0000
Message-ID: <99246.rc531232996@nixpkgs.nixlore.dev>
In-Reply-To: <99246.patch.68a379e36456@nixpkgs.nixlore.dev>
References: <99246@nixpkgs.nixlore.dev> <99246.patch.68a379e36456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99246#discussion_r531232996
X-GitHub-Login: SuperSandro2000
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

This line makes it fail on darwin:

```
make[2]: *** No rule to make target '/nix/store/02008j3yn1hs92wncj170j3przajm7j9-libxml2-2.9.10/lib/libxml2.so', needed by 'examples/IfcParseExamples'.  Stop.
make[2]: *** Waiting for unfinished jobs....
```

```
 tree /nix/store/02008j3yn1hs92wncj170j3przajm7j9-libxml2-2.9.10/lib/
/nix/store/02008j3yn1hs92wncj170j3przajm7j9-libxml2-2.9.10/lib/
├── libxml2.2.dylib
├── libxml2.dylib -> libxml2.2.dylib
└── libxml2.la

0 directories, 3 files
```

It should probably be ``libxml2.dylib`` on darwin.
