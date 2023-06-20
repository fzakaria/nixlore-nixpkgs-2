From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grim: 1.4.0 -> 1.4.1
Date: Tue, 20 Jun 2023 22:11:06 +0000
Message-ID: <238838.patch.664602c8f945@nixpkgs.nixlore.dev>
In-Reply-To: <238838@nixpkgs.nixlore.dev>
References: <238838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238838/commits/664602c8f94570a68178bf07ee7505c40460f874
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://git.sr.ht/~emersion/grim/refs/v1.4.1
---
 pkgs/tools/graphics/grim/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/graphics/grim/default.nix b/pkgs/tools/graphics/grim/default.nix
index a63d77a5aa29..71a268de7d65 100644
--- a/pkgs/tools/graphics/grim/default.nix
+++ b/pkgs/tools/graphics/grim/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchFromSourcehut
-, fetchpatch
 , pixman
 , libpng
 , libjpeg
@@ -16,28 +15,19 @@
 
 stdenv.mkDerivation rec {
   pname = "grim";
-  version = "1.4.0";
+  version = "1.4.1";
 
   src = fetchFromSourcehut {
     owner = "~emersion";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-lwJn1Lysv1qLauqmrduUlzdoKUrUM5uBjv+dWSsrM6w=";
+    sha256 = "sha256-5csJqRLNqhyeXR4dEQtnPUSwuZ8oY+BIt6AVICkm1+o=";
   };
 
   mesonFlags = [
     "-Dwerror=false"
   ];
 
-  patches = [
-    # Fixes build on 32bit platforms. Patch is upstream, but unreleased
-    (fetchpatch {
-      name = "grim-fix-32bit-printf.patch";
-      url = "https://git.sr.ht/~emersion/grim/commit/89e02e663fabc534b7e7039514f60a8c5d70070d.patch";
-      sha256 = "1gwb060v3q856p84y0mqqpkqmgb9jwn70y4mzv35y4b9xld8inci";
-    })
-  ];
-
   nativeBuildInputs = [
     meson
     ninja
