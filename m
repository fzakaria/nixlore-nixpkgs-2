From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5.mkDerivation Support creating overlay style overridable recursive attribute sets
Date: Wed, 04 May 2022 14:15:32 +0000
Message-ID: <171535.patch.61b511ea075c@nixpkgs.nixlore.dev>
In-Reply-To: <171535@nixpkgs.nixlore.dev>
References: <171535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171535/commits/61b511ea075cd29686198c5da1d4b69ca8c8f128
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implemented in #119942 and was pointed out that it wasn't working in https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-1117327772.
---
 .../development/libraries/qt-5/mkDerivation.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/mkDerivation.nix b/pkgs/development/libraries/qt-5/mkDerivation.nix
index 98f9a05fac7c..3db56147dac2 100644
--- a/pkgs/development/libraries/qt-5/mkDerivation.nix
+++ b/pkgs/development/libraries/qt-5/mkDerivation.nix
@@ -1,17 +1,6 @@
 { lib, debug, wrapQtAppsHook }:
 
-let inherit (lib) optional; in
-
 mkDerivation:
-
-args:
-
-let
-  args_ = {
-
-    nativeBuildInputs = (args.nativeBuildInputs or []) ++ [ wrapQtAppsHook ];
-
-  };
-in
-
-mkDerivation (args // args_)
+finalAttrs: (mkDerivation finalAttrs).overrideAttrs(previousAttrs: {
+  nativeBuildInputs = previousAttrs.nativeBuildInputs or [ ] ++ [ wrapQtAppsHook ];
+})
