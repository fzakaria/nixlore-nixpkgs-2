From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ceres-solver: Fix discovery of SuiteSparse >= 6.0
Date: Wed, 15 Feb 2023 00:03:48 +0000
Message-ID: <216401.patch.128c3897f106@nixpkgs.nixlore.dev>
In-Reply-To: <216401@nixpkgs.nixlore.dev>
References: <216401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216401/commits/128c3897f10662a44f0596a26c435b091518e586
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ceres-solver/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ceres-solver/default.nix b/pkgs/development/libraries/ceres-solver/default.nix
index a5119f4a7f65..299642535439 100644
--- a/pkgs/development/libraries/ceres-solver/default.nix
+++ b/pkgs/development/libraries/ceres-solver/default.nix
@@ -1,6 +1,5 @@
 { lib
 , stdenv
-, fetchpatch
 , fetchurl
 , blas
 , cmake
@@ -36,6 +35,13 @@ stdenv.mkDerivation rec {
     "-DBUILD_SHARED_LIBS=${if enableStatic then "OFF" else "ON"}"
   ];
 
+  patches = [
+    (fetchurl {
+      url = "https://github.com/ceres-solver/ceres-solver/commit/352b320ab1b5438a0838aea09cbbf07fa4ff5d71.patch";
+      hash = "sha256-jUXzsv20xj/mGIJ1X2QaBzGSG3FCzsK8iZYgWiodxVw=";
+    })
+  ];
+
   # The Basel BUILD file conflicts with the cmake build directory on
   # case-insensitive filesystems, eg. darwin.
   preConfigure = ''
