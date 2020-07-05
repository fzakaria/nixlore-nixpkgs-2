From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.gdcm: 3.0.6 -> 3.0.7
Date: Sun, 05 Jul 2020 21:27:04 +0000
Message-ID: <92377.rc449920475@nixpkgs.nixlore.dev>
In-Reply-To: <92377.patch.8831dc3c1afc@nixpkgs.nixlore.dev>
References: <92377@nixpkgs.nixlore.dev> <92377.patch.8831dc3c1afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92377#discussion_r449920475
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdcm/default.nix b/pkgs/development/libraries/gdcm/default.nix
> @@ -1,29 +1,37 @@
> [...]
> +  '' + stdenv.lib.optionalString enablePython ''
> +    cmakeFlags="$cmakeFlags -DGDCM_INSTALL_PYTHONMODULE_DIR=$out/lib/${python.libPrefix}/site-packages"
> +  '';
> +
> +
>    enableParallelBuilding = true;
> -  buildInputs = [ cmake vtk_7 ] ++ stdenv.lib.optional stdenv.isDarwin [ darwin.apple_sdk.frameworks.ApplicationServices darwin.apple_sdk.frameworks.Cocoa ];
> +  buildInputs = [ cmake vtk_7 ] ++ stdenv.lib.optional stdenv.isDarwin [ darwin.apple_sdk.frameworks.ApplicationServices darwin.apple_sdk.frameworks.Cocoa ] ++ stdenv.lib.optional enablePython [ swig python ];

please format
```suggestion
  buildInputs = [ cmake vtk_7 ] 
    ++ stdenv.lib.optional stdenv.isDarwin [
      darwin.apple_sdk.frameworks.ApplicationServices
      darwin.apple_sdk.frameworks.Cocoa
    ] ++ stdenv.lib.optional enablePython [ swig python ];
```
