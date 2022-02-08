From: "Malte" <3236302+malte-christian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gd: don't propagate build inputs
Date: Tue, 08 Feb 2022 19:28:07 +0000
Message-ID: <158698.patch.1e5cd86cd9fb@nixpkgs.nixlore.dev>
In-Reply-To: <158698@nixpkgs.nixlore.dev>
References: <158698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158698/commits/1e5cd86cd9fba5d924e1fcebd76d2912ba7badfc
X-GitHub-Login: malte-christian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gd/default.nix b/pkgs/development/libraries/gd/default.nix
index 24ec640663c7..7b12a6f4da1c 100644
--- a/pkgs/development/libraries/gd/default.nix
+++ b/pkgs/development/libraries/gd/default.nix
@@ -42,8 +42,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoconf automake pkg-config ];
 
-  buildInputs = [ zlib fontconfig freetype ];
-  propagatedBuildInputs = [ libpng libjpeg libwebp libtiff libXpm libavif ];
+  buildInputs =
+    [ zlib fontconfig freetype libpng libjpeg libwebp libtiff libXpm libavif ];
 
   outputs = [ "bin" "dev" "out" ];
 
