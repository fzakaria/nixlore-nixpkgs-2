From: "Axel Forsman" <axelsfor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] Group gurobipy Linux package sections
Date: Sat, 24 Apr 2021 12:48:12 +0000
Message-ID: <120525.patch.749969577175@nixpkgs.nixlore.dev>
In-Reply-To: <120525@nixpkgs.nixlore.dev>
References: <120525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120525/commits/7499695771756b38dff3311a3d7eea3dcd123d0f
X-GitHub-Login: axelf4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gurobipy/linux.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/gurobipy/linux.nix b/pkgs/development/python-modules/gurobipy/linux.nix
index 74ba08e3de78..f8724e7ddbe1 100644
--- a/pkgs/development/python-modules/gurobipy/linux.nix
+++ b/pkgs/development/python-modules/gurobipy/linux.nix
@@ -3,10 +3,15 @@
 buildPythonPackage {
   pname = "gurobipy";
   version = "9.1.2";
+
   src = gurobi.src;
+
   setSourceRoot = "sourceRoot=$(echo gurobi*/*64)";
+
   patches = [ ./no-clever-setup.patch ];
+
   postInstall = "mv lib/libgurobi*.so* $out/lib";
+
   postFixup =
     ''
       patchelf --set-rpath $out/lib \
