From: "Axel Forsman" <axelsfor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] Add gurobipy metadata
Date: Sat, 24 Apr 2021 12:48:13 +0000
Message-ID: <120525.patch.b8afaf8c1461@nixpkgs.nixlore.dev>
In-Reply-To: <120525@nixpkgs.nixlore.dev>
References: <120525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120525/commits/b8afaf8c14619c38d353b983274aaee14c7e5bed
X-GitHub-Login: axelf4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gurobipy/linux.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/gurobipy/linux.nix b/pkgs/development/python-modules/gurobipy/linux.nix
index f8724e7ddbe1..db0e86929fac 100644
--- a/pkgs/development/python-modules/gurobipy/linux.nix
+++ b/pkgs/development/python-modules/gurobipy/linux.nix
@@ -17,4 +17,11 @@ buildPythonPackage {
       patchelf --set-rpath $out/lib \
         $out/lib/${python.libPrefix}/site-packages/gurobipy/gurobipy.so
     '';
+
+  meta = with lib; {
+    description = "The Gurobi Python interface";
+    homepage = "https://www.gurobi.com";
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+  };
 }
