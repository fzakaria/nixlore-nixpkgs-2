From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] Update pkgs/development/python-modules/gurobipy/linux.nix
Date: Sat, 24 Apr 2021 12:48:15 +0000
Message-ID: <120525.patch.ec248a9237ca@nixpkgs.nixlore.dev>
In-Reply-To: <120525@nixpkgs.nixlore.dev>
References: <120525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120525/commits/ec248a9237cab8659ee27bd4bb5679e011f7b042
X-GitHub-Login: axelf4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gurobipy/linux.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/gurobipy/linux.nix b/pkgs/development/python-modules/gurobipy/linux.nix
index 8b9a785279d8..8099de905142 100644
--- a/pkgs/development/python-modules/gurobipy/linux.nix
+++ b/pkgs/development/python-modules/gurobipy/linux.nix
@@ -12,11 +12,10 @@ buildPythonPackage {
 
   postInstall = "mv lib/libgurobi*.so* $out/lib";
 
-  postFixup =
-    ''
-      patchelf --set-rpath $out/lib \
-        $out/lib/${python.libPrefix}/site-packages/gurobipy/gurobipy.so
-    '';
+  postFixup = ''
+    patchelf --set-rpath $out/lib \
+      $out/lib/${python.libPrefix}/site-packages/gurobipy/gurobipy.so
+  '';
 
   meta = with lib; {
     description = "The Gurobi Python interface";
