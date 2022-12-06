From: "Maxine Aubrey" <maxeaubrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tracker: drop sqlite compat patch
Date: Tue, 06 Dec 2022 23:59:13 +0000
Message-ID: <204882.patch.bfbfcb70c4bf@nixpkgs.nixlore.dev>
In-Reply-To: <204882@nixpkgs.nixlore.dev>
References: <204882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204882/commits/bfbfcb70c4bfc167491b6c3fc989693da4716673
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tracker/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
index fe498d590eac..e5ea8b17f6aa 100644
--- a/pkgs/development/libraries/tracker/default.nix
+++ b/pkgs/development/libraries/tracker/default.nix
@@ -1,7 +1,6 @@
 { stdenv
 , lib
 , fetchurl
-, fetchpatch
 , gettext
 , meson
 , ninja
@@ -39,14 +38,6 @@ stdenv.mkDerivation rec {
     sha256 = "Tm3xQqT3BIePypjrtaIkdQ5epUaqKqq6pyanNUC9FzE=";
   };
 
-  patches = [
-    # Backport compatibility fix for newer SQLite.
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/tracker/-/merge_requests/552.patch";
-      sha256 = "1pmhhj47dbn654vb6a0kh5h6hw71lvaqxr141r60zrv5zx7m3sh9";
-    })
-  ];
-
   postPatch = ''
     patchShebangs utils/data-generators/cc/generate
   '';
