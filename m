From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cross compilation fixes
Date: Fri, 07 Apr 2023 23:30:15 +0000
Message-ID: <225103.rc1161023706@nixpkgs.nixlore.dev>
In-Reply-To: <225103.rc1161008908@nixpkgs.nixlore.dev>
References: <225103@nixpkgs.nixlore.dev> <225103.rc1161008908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225103#discussion_r1161023706
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidfuzz-cpp/default.nix b/pkgs/development/libraries/rapidfuzz-cpp/default.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
>      catch2_3
>    ];
>  
> -  doCheck = true;
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

oh, the final value of `doCheck` isn't visible at this point in the derivation, so the above `cmakeFlags = lib.optionals doCheck ...` wouldn't evaluate as desired.

here's an alternate way to achieve the same thing. i'll let you decide if it's better or not (feel free to commit it if you think so):
```diff
diff --git a/pkgs/development/libraries/rapidfuzz-cpp/default.nix b/pkgs/development/libraries/rapidfuzz-cpp/default.nix
index 9cde99b69f0..04480a5d31f 100644
--- a/pkgs/development/libraries/rapidfuzz-cpp/default.nix
+++ b/pkgs/development/libraries/rapidfuzz-cpp/default.nix
@@ -20,9 +20,11 @@ stdenv.mkDerivation rec {
     cmake
   ];
 
-  cmakeFlags = lib.optionals doCheck [
-    "-DRAPIDFUZZ_BUILD_TESTING=ON"
-  ];
+  preConfigure = ''
+    if [ -n "$doCheck" ]; then
+      cmakeFlags="$cmakeFlags -DRAPIDFUZZ_BUILD_TESTING=ON"
+    fi
+ '';
 
   CXXFLAGS = lib.optionals stdenv.cc.isClang [
     # error: no member named 'fill' in namespace 'std'
@@ -33,8 +35,6 @@ stdenv.mkDerivation rec {
     catch2_3
   ];
 
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-
   meta = {
     description = "Rapid fuzzy string matching in C++ using the Levenshtein Distance";
     homepage = "https://github.com/maxbachmann/rapidfuzz-cpp";
```

i may peek upstream to see why they're using `RAPIDFUZZ_BUILD_TESTING` instead of `BUILD_TESTING`: might be able to remove this stuff here if they want to switch that.
