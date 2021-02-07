From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] dolfin: disable HDF5 due to build problems
Date: Sun, 07 Feb 2021 04:40:53 +0000
Message-ID: <112262.patch.45492aeaf1cf@nixpkgs.nixlore.dev>
In-Reply-To: <112262@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262/commits/45492aeaf1cf36af501fb408af223a20cef4c6b4
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/dolfin/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/dolfin/default.nix b/pkgs/development/libraries/dolfin/default.nix
index a376093d9cfd..f72422d11ee1 100644
--- a/pkgs/development/libraries/dolfin/default.nix
+++ b/pkgs/development/libraries/dolfin/default.nix
@@ -82,7 +82,8 @@ stdenv.mkDerivation rec {
     "-DDOLFIN_AUTO_DETECT_MPI=ON"
     "-DDOLFIN_ENABLE_CHOLMOD=ON"
     "-DDOLFIN_ENABLE_DOCS=ON"
-    "-DDOLFIN_ENABLE_HDF5=ON"
+    # HDF5 had symbols change between 1.10 and 1.12, currently broken on fenics 2019.1.0
+    "-DDOLFIN_ENABLE_HDF5=OFF"
     "-DDOLFIN_ENABLE_MPI=ON"
     "-DDOLFIN_ENABLE_SCOTCH=ON"
     "-DDOLFIN_ENABLE_UMFPACK=ON"
