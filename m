From: "tranquillity-codes" <dev@itycodes.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] conky: clean up compiler flags
Date: Sun, 19 Feb 2023 20:41:19 +0000
Message-ID: <217224.patch.eb258290305a@nixpkgs.nixlore.dev>
In-Reply-To: <217224@nixpkgs.nixlore.dev>
References: <217224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217224/commits/eb258290305a64a5f6534cf26268eadd0877083f
X-GitHub-Login: tranquillity-codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/conky/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
index a9ac58d13e3d..68b174dba5b3 100644
--- a/pkgs/os-specific/linux/conky/default.nix
+++ b/pkgs/os-specific/linux/conky/default.nix
@@ -76,11 +76,6 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-a0RGgX325NztDcQwg9+ibxOstU0MSS3eSTaljgt9qPQ=";
   };
 
-  # For some reason -Werror is on by default, causing the project to fail compilation.
-  buildPhase = ''
-    make
-  '';
-  NIX_CFLAGS_COMPILE = "-Wno-error";
 
   postPatch = ''
     sed -i -e '/include.*CheckIncludeFile)/i include(CheckIncludeFiles)' \
@@ -91,7 +86,11 @@ stdenv.mkDerivation rec {
     cp ${catch2}/include/catch2/catch.hpp tests/catch2/catch.hpp
   '';
 
-  NIX_LDFLAGS = "-lgcc_s";
+  env = {
+    # For some reason -Werror is on by default, causing the project to fail compilation.
+    NIX_CFLAGS_COMPILE = "-Wno-error";
+    NIX_LDFLAGS = "-lgcc_s";
+  };
 
   nativeBuildInputs = [ cmake pkg-config ];
   buildInputs = [ glib libXinerama ]
