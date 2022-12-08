From: "Ian-Woo Kim" <ianwookim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shared library
Date: Thu, 08 Dec 2022 18:28:13 +0000
Message-ID: <205164.patch.bd1cb8a3f978@nixpkgs.nixlore.dev>
In-Reply-To: <205164@nixpkgs.nixlore.dev>
References: <205164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205164/commits/bd1cb8a3f978907c40d85c2bd5d14826365d8067
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ogdf/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ogdf/default.nix b/pkgs/development/libraries/ogdf/default.nix
index d1f1f54ec01b..e88fc796ba77 100644
--- a/pkgs/development/libraries/ogdf/default.nix
+++ b/pkgs/development/libraries/ogdf/default.nix
@@ -13,7 +13,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake doxygen ];
 
-  cmakeFlags = [ "-DCMAKE_CXX_FLAGS=-fPIC" ];
+  cmakeFlags = [
+    "-DCMAKE_CXX_FLAGS=-fPIC"
+    "-DBUILD_SHARED_LIBS=ON"
+    "-DOGDF_WARNING_ERRORS=OFF"
+  ];
 
   meta = with lib; {
     description = "Open Graph Drawing Framework/Open Graph algorithms and Data structure Framework";
