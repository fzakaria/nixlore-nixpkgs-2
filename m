From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blender: Switch to OpenColorIO 2.x
Date: Sun, 20 Jun 2021 11:36:49 +0000
Message-ID: <127522.rc654921568@nixpkgs.nixlore.dev>
In-Reply-To: <127522.rc654893001@nixpkgs.nixlore.dev>
References: <127522@nixpkgs.nixlore.dev> <127522.rc654893001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127522#discussion_r654921568
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
> @@ -1,47 +1,28 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "12srvxca51czpfjl0gabpidj9n84mw78ivxy5w75qhq2mmc798sb";
> +    sha256 = "194j9jp5c8ws0fryiz936wyinphnpzwpqnzvw9ryx6rbiwrba487";
>    };
>  
> -  outputs = [ "bin" "out" "dev" ];
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ expat libyamlcpp ilmbase pystring lcms2 python3Packages.pybind11 ];

Can confirm this fixes the build
```diff
diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
index d9de24b7fa0..573d5f62cd6 100644
--- a/pkgs/development/libraries/opencolorio/default.nix
+++ b/pkgs/development/libraries/opencolorio/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, cmake, expat, libyamlcpp, ilmbase, pystring, lcms2, python3Packages }:
+{ stdenv, lib, fetchFromGitHub, cmake, expat, libyamlcpp, ilmbase, pystring, lcms2, python3Packages, Carbon, GLUT, Cocoa }:
 
 with lib;
 
@@ -14,7 +14,11 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ expat libyamlcpp ilmbase pystring lcms2 python3Packages.pybind11 ];
+  buildInputs = [
+    expat libyamlcpp ilmbase pystring lcms2 python3Packages.pybind11
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    Carbon GLUT Cocoa
+  ];
 
   cmakeFlags = [ "-DOCIO_INSTALL_EXT_PACKAGES=NONE" ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 42306cf5b27..2877c8da84d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17514,7 +17514,9 @@ in
   openldap = callPackage ../development/libraries/openldap { };
 
   opencolorio1 = callPackage ../development/libraries/opencolorio/1.x.nix { };
-  opencolorio2 = callPackage ../development/libraries/opencolorio { };
+  opencolorio2 = callPackage ../development/libraries/opencolorio {
+    inherit (darwin.apple_sdk.frameworks) Carbon GLUT Cocoa;
+  };
   opencolorio = opencolorio1;
 
   opendmarc = callPackage ../development/libraries/opendmarc { };
```
