From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/25] fix: cmakeBuildType Debug
Date: Fri, 02 Sep 2022 20:01:20 +0000
Message-ID: <189504.patch.4f0f128e0814@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504/commits/4f0f128e0814e0a936b70776a90a1e35be29a54d
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/qtcreator/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
index 55859ec863ba..ea6ea49494c1 100644
--- a/pkgs/development/tools/qtcreator/default.nix
+++ b/pkgs/development/tools/qtcreator/default.nix
@@ -64,9 +64,7 @@ stdenv.mkDerivation rec {
 
   buildFlags = optional withDocumentation "docs";
 
-  cmakeFlags = [
-    "-DCMAKE_BUILD_TYPE=Debug"
-  ];
+  cmakeBuildType = "Debug";
 
   installFlags = [ "INSTALL_ROOT=$(out)" ] ++ optional withDocumentation "install_docs";
 
