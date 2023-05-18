From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kicad: add CoreFoundation on darwin
Date: Thu, 18 May 2023 06:52:46 +0000
Message-ID: <232569.patch.ac0bd46dedbe@nixpkgs.nixlore.dev>
In-Reply-To: <232569@nixpkgs.nixlore.dev>
References: <232569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232569/commits/ac0bd46dedbe75aebf3c1ab1c3daa349cff9039f
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/kicad/base.nix | 3 ++-
 pkgs/top-level/all-packages.nix                      | 4 +++-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
index 5f046469191f..04c58ddcc447 100644
--- a/pkgs/applications/science/electronics/kicad/base.nix
+++ b/pkgs/applications/science/electronics/kicad/base.nix
@@ -34,6 +34,7 @@
 , libXtst
 , pcre2
 , libdeflate
+, CoreFoundation
 
 , swig4
 , python
@@ -136,7 +137,7 @@ stdenv.mkDerivation rec {
     dbus
     at-spi2-core
     libXtst
-  ];
+  ] + lib.optional stdenv.isDarwin CoreFoundation;
 
   buildInputs = [
     libGLU
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a892fef32e01..06cb4cb21fdb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38256,7 +38256,9 @@ with pkgs;
   horizon-eda = callPackage ../applications/science/electronics/horizon-eda { };
 
   # this is a wrapper for kicad.base and kicad.libraries
-  kicad = callPackage ../applications/science/electronics/kicad { };
+  kicad = callPackage ../applications/science/electronics/kicad {
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation;
+  };
   kicad-small = kicad.override { pname = "kicad-small"; with3d = false; };
   kicad-unstable = kicad.override { pname = "kicad-unstable"; stable = false; };
   # mostly here so the kicad-unstable components (except packages3d) get built
