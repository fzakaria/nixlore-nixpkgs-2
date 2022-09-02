From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/25] quickfix: set CMAKE_INSTALL_DATAROOTDIR
Date: Fri, 02 Sep 2022 20:01:39 +0000
Message-ID: <189504.patch.8860ffe4487e@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504/commits/8860ffe4487e7b734ac78a837093e3ce9d230eec
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/qtcreator/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
index 2301354ca725..5467b7fdcd24 100644
--- a/pkgs/development/tools/qtcreator/default.nix
+++ b/pkgs/development/tools/qtcreator/default.nix
@@ -81,6 +81,12 @@ stdenv.mkDerivation rec {
     cp -v ${./QtCreatorAPIInternal.cmake} cmake/QtCreatorAPIInternal.cmake
   '';
 
+  cmakeFlags = [
+    # workaround for missing CMAKE_INSTALL_DATAROOTDIR
+    # in pkgs/development/tools/build-managers/cmake/setup-hook.sh
+    "-DCMAKE_INSTALL_DATAROOTDIR=${placeholder "out"}/share"
+  ];
+
   #buildFlags = optional withDocumentation "docs";
 
   cmakeBuildType = "Debug";
