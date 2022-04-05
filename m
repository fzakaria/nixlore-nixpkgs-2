From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mathematica: Support specifying a version via override
Date: Tue, 05 Apr 2022 18:14:57 +0000
Message-ID: <167383.patch.33241a42d2b5@nixpkgs.nixlore.dev>
In-Reply-To: <167383@nixpkgs.nixlore.dev>
References: <167383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167383/commits/33241a42d2b548e758ac178a13426abf7cd5685a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add majorVersion and minorVersion arguments to l10ns.nix .
---
 .../science/math/mathematica/11.nix           |  6 ++---
 .../science/math/mathematica/default.nix      |  4 ++-
 .../science/math/mathematica/l10ns.nix        | 27 ++++++++++---------
 3 files changed, 20 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/science/math/mathematica/11.nix b/pkgs/applications/science/math/mathematica/11.nix
index f6f0046d2725..76f54d5c82c0 100644
--- a/pkgs/applications/science/math/mathematica/11.nix
+++ b/pkgs/applications/science/math/mathematica/11.nix
@@ -19,6 +19,8 @@
 , libxml2
 , libuuid
 , lang ? "en"
+, majorVersion ? "11"
+, minorVersion ? null
 , libGL
 , libGLU
 }:
@@ -26,9 +28,7 @@
 let
   l10n =
     import ./l10ns.nix {
-      lib = lib;
-      inherit requireFile lang;
-      majorVersion = "11";
+      inherit lib majorVersion minorVersion requireFile lang;
     };
 in
 stdenv.mkDerivation rec {
diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index d24cff9e86ce..6c34b5a0e30b 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -35,11 +35,13 @@
 , xorg
 , zlib
 , lang ? "en"
+, majorVersion ? "13"
+, minorVersion ? null
 }:
 
 let
   l10n = import ./l10ns.nix {
-    inherit lib requireFile lang;
+    inherit lib requireFile lang majorVersion minorVersion;
   };
 in stdenv.mkDerivation {
   inherit (l10n) version name src;
diff --git a/pkgs/applications/science/math/mathematica/l10ns.nix b/pkgs/applications/science/math/mathematica/l10ns.nix
index 60841eaa3ee2..1ac7f0f796e4 100644
--- a/pkgs/applications/science/math/mathematica/l10ns.nix
+++ b/pkgs/applications/science/math/mathematica/l10ns.nix
@@ -1,7 +1,8 @@
 { lib
 , requireFile
 , lang
-, majorVersion ? null
+, majorVersion
+, minorVersion ? null
 }:
 
 let allVersions = with lib; flip map
@@ -91,16 +92,16 @@ let allVersions = with lib; flip map
       inherit sha256;
     };
   });
-minVersion =
-  with lib;
-  if majorVersion == null
-  then elemAt (builtins.splitVersion (elemAt allVersions 0).version) 0
-  else majorVersion;
-maxVersion = toString (1 + builtins.fromJSON minVersion);
 in
-with lib;
-findFirst (l: (l.lang == lang
-               && l.version >= minVersion
-               && l.version < maxVersion))
-          (throw "Version ${minVersion} in language ${lang} not supported")
-          allVersions
+  lib.findFirst (l: (
+    l.lang == lang && (if builtins.isNull minorVersion then
+      (builtins.elemAt (lib.splitVersion l.version) 0) == majorVersion
+    else
+      l.version == "${majorVersion}.${minorVersion}"
+    )
+  )) (throw "Version ${if builtins.isNull minorVersion then
+    majorVersion
+  else
+    "${majorVersion}.${minorVersion}"
+  } in language ${lang} not supported")
+    allVersions
