From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pdcurses: simplify installPhase code
Date: Fri, 30 Jul 2021 15:34:07 +0000
Message-ID: <132084.patch.675ebf67e19c@nixpkgs.nixlore.dev>
In-Reply-To: <132084@nixpkgs.nixlore.dev>
References: <132084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132084/commits/675ebf67e19cae8168cc1af78e5fdcd995d515e9
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/PDCurses/default.nix            | 23 ++++++++-----------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/PDCurses/default.nix b/pkgs/development/libraries/PDCurses/default.nix
index 2ca9ff5dadbb..63196d04d0b4 100644
--- a/pkgs/development/libraries/PDCurses/default.nix
+++ b/pkgs/development/libraries/PDCurses/default.nix
@@ -21,25 +21,14 @@ let
       license = licenses.publicDomain;
       maintainers = with maintainers; [ hqurve ];
     };
-
   };
 
-  maker = name: {installPhase ? null, ...}@attrs:
+  maker = name: attrs:
     stdenv.mkDerivation ( base
     // {
       name = "PDCurses-${name}";
       sourceRoot = "source/${name}";
-    }
-    // attrs
-    // lib.attrsets.optionalAttrs (installPhase != null){
-      installPhase = ''
-        runHook preInstall
-
-        ${installPhase}
-
-        runHook postInstall
-      '';
-    });
+    } // attrs);
 
 
   platforms = {
@@ -92,11 +81,15 @@ let
         gcc -shared -o pdcurses.so *.o
       '';
       installPhase = ''
+        runHook preInstall
+
         mkdir -p $out/include
         cp pdcsdl.h $out/include
 
         mkdir -p $out/lib
         cp pdcurses.so $out/lib/libpdcurses.so
+
+        runHook postInstall
       '';
     };
     sdl2 = {
@@ -105,11 +98,15 @@ let
         gcc -shared -o pdcurses.so *.o
       '';
       installPhase = ''
+        runHook preInstall
+
         mkdir -p $out/include
         cp pdcsdl.h $out/include
 
         mkdir -p $out/lib
         cp pdcurses.so $out/lib/libpdcurses.so
+
+        runHook postInstall
       '';
     };
   };
