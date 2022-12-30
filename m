From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gmsh: enable parallel building
Date: Fri, 30 Dec 2022 18:56:17 +0000
Message-ID: <208396.patch.4ed69ca0957e@nixpkgs.nixlore.dev>
In-Reply-To: <208396@nixpkgs.nixlore.dev>
References: <208396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208396/commits/4ed69ca0957e29c40bcabb6f55c634b590b3a669
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/gmsh/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/math/gmsh/default.nix b/pkgs/applications/science/math/gmsh/default.nix
index f88e59857aa1..3153c128057a 100644
--- a/pkgs/applications/science/math/gmsh/default.nix
+++ b/pkgs/applications/science/math/gmsh/default.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
     xorg.libICE
   ];
 
+  enableParallelBuilding = true;
+
   # N.B. the shared object is used by bindings
   cmakeFlags = [
     "-DENABLE_BUILD_SHARED=ON"
