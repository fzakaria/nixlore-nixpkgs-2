From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kicad.libraries.packages3d: use stepreduce & stepZ
Date: Fri, 11 Aug 2023 11:03:50 +0000
Message-ID: <248517.patch.74b73ac93567@nixpkgs.nixlore.dev>
In-Reply-To: <248517@nixpkgs.nixlore.dev>
References: <248517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248517/commits/74b73ac935674c9c88ba685cafb30ccc122afcc9
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this makes it buildable by hydra

stepreduce brings down closure size from 5.4G to 3.3G
zip brings it down from 3.3G to 1.6G (or 5.4G to 1.9G without reduce)

xz compressed NAR sizes are:
plain: 373M
gzip: 712M
zip: 712M
stepreduce: 262M
stepreduce & gzip: 465M
stepreduce & zip: 468M
---
 .../science/electronics/kicad/libraries.nix     | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/libraries.nix b/pkgs/applications/science/electronics/kicad/libraries.nix
index 9591cbc31c39..327f77d1c42f 100644
--- a/pkgs/applications/science/electronics/kicad/libraries.nix
+++ b/pkgs/applications/science/electronics/kicad/libraries.nix
@@ -2,6 +2,9 @@
 , cmake
 , gettext
 , libSrc
+, stepreduce
+, parallel
+, zip
 }:
 let
   mkLib = name:
@@ -11,14 +14,20 @@ let
 
       src = libSrc name;
 
-      nativeBuildInputs = [ cmake ];
+      nativeBuildInputs = [ cmake ]
+        ++ lib.optionals (name == "packages3d") [
+          stepreduce
+          parallel
+          zip
+        ];
+
+      postInstall = lib.optional (name == "packages3d") ''
+        find $out -type f -name '*.step' | parallel 'stepreduce {} {} && zip -9 {.}.stpZ {} && rm {}'
+      '';
 
       meta = rec {
         license = lib.licenses.cc-by-sa-40;
         platforms = lib.platforms.all;
-        # the 3d models are a ~1 GiB download and occupy ~5 GiB in store.
-        # this would exceed the hydra output limit
-        hydraPlatforms = if (name == "packages3d") then [ ] else platforms;
       };
     };
 in
