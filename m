From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] Update pkgs/development/python-modules/gurobipy/linux.nix
Date: Sat, 24 Apr 2021 12:48:16 +0000
Message-ID: <120525.patch.78cc1216bf1c@nixpkgs.nixlore.dev>
In-Reply-To: <120525@nixpkgs.nixlore.dev>
References: <120525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120525/commits/78cc1216bf1cc2299df820eecb7d74d1459ffb89
X-GitHub-Login: axelf4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gurobipy/linux.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gurobipy/linux.nix b/pkgs/development/python-modules/gurobipy/linux.nix
index 8099de905142..ebcdc0e73f25 100644
--- a/pkgs/development/python-modules/gurobipy/linux.nix
+++ b/pkgs/development/python-modules/gurobipy/linux.nix
@@ -10,7 +10,9 @@ buildPythonPackage {
 
   patches = [ ./no-clever-setup.patch ];
 
-  postInstall = "mv lib/libgurobi*.so* $out/lib";
+  postInstall = ''
+    mv lib/libgurobi*.so* $out/lib
+  '';
 
   postFixup = ''
     patchelf --set-rpath $out/lib \
