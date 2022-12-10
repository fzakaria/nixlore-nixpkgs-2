From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: 9.1.0 -> 9.1.1
Date: Sat, 10 Dec 2022 21:24:15 +0000
Message-ID: <204148.c1345387297@nixpkgs.nixlore.dev>
In-Reply-To: <204148@nixpkgs.nixlore.dev>
References: <204148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204148#issuecomment-1345387297
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for explanation @risicle .

Do you mean doing something like this ?

```
diff --git a/pkgs/proj/default.nix b/pkgs/proj/default.nix
index 96479d8..41cb732 100644
--- a/pkgs/proj/default.nix
+++ b/pkgs/proj/default.nix
@@ -14,14 +14,14 @@
 , python3
 }:

-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "proj";
   version = "9.1.1";

   src = fetchFromGitHub {
     owner = "OSGeo";
     repo = "PROJ";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-yw7eSm64qFFt9egJWKVyVo0e7xQRSmfUY7pk6Cwvwdk=";
   };

@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {

   passthru.tests = {
     python = python3.pkgs.pyproj;
-    proj = callPackage ./tests.nix { };
+    proj = callPackage ./tests.nix { proj = finalAttrs.finalPackage; };
   };

   meta = with lib; {
@@ -73,4 +73,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     maintainers = with maintainers; [ dotlambda ];
   };
-}
+})
```
