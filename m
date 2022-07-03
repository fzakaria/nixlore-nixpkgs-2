From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.polars: init at 0.13.19
Date: Sun, 03 Jul 2022 19:43:33 +0000
Message-ID: <167959.c1173160111@nixpkgs.nixlore.dev>
In-Reply-To: <167959@nixpkgs.nixlore.dev>
References: <167959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167959#issuecomment-1173160111
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try sth like this - my build makes some progress but then complains about using unstable features. 

```diff
diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
index 5b1e1a5ecbb..e73e4976d36 100644
--- a/pkgs/development/python-modules/polars/default.nix
+++ b/pkgs/development/python-modules/polars/default.nix
@@ -5,6 +5,7 @@
 , rustPlatform
 , libiconv
 , fetchzip
+, cmake
 }:
 let
   pname = "polars";
@@ -31,9 +32,10 @@ buildPythonPackage {
     name = "${pname}-${version}";
     sha256 = "sha256-KEt8lITY4El2afuh2cxnrDkXGN3MZgfKQU3Pe2jECF0=";
   };
+  dontUseCmakeConfigure = true;
   cargoRoot = "py-polars";
 
-  nativeBuildInputs = with rustPlatform; [ cargoSetupHook maturinBuildHook ];
+  nativeBuildInputs = with rustPlatform; [ cargoSetupHook maturinBuildHook cmake ];
 
   buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
```
