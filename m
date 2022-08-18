From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] babl: fix compilation with meson 0.63
Date: Thu, 18 Aug 2022 01:10:56 +0000
Message-ID: <187200.patch.a1d817e29f2d@nixpkgs.nixlore.dev>
In-Reply-To: <187200@nixpkgs.nixlore.dev>
References: <187200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187200/commits/a1d817e29f2dce01ac68c1ccc7b53510a852ff7f
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream: https://gitlab.gnome.org/GNOME/babl/-/merge_requests/45/

Hydra: https://hydra.nixos.org/build/187630400
---
 pkgs/development/libraries/babl/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/babl/default.nix b/pkgs/development/libraries/babl/default.nix
index 3d396a0b2855..9a0aadbf2c42 100644
--- a/pkgs/development/libraries/babl/default.nix
+++ b/pkgs/development/libraries/babl/default.nix
@@ -1,5 +1,6 @@
 { stdenv
 , lib
+, fetchpatch
 , fetchurl
 , meson
 , ninja
@@ -20,6 +21,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-9mdzUCiUS2N1rRjxYKZM65P1x9zKqdh1HeNZd3SIosE=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/babl/-/commit/b05b2826365a7dbc6ca1bf0977b848055cd0cbb6.patch";
+      hash = "sha256-zyDOc6FcVyZeMij1XjJ46XXWLO5MMz9ZqLKjjT6VSCI=";
+    })
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
