From: "Jairo Llopis" <yajo.sk8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] k3s: dynamic detection of all k3s packages
Date: Thu, 09 Feb 2023 09:58:24 +0000
Message-ID: <215482.patch.0ca947e125c5@nixpkgs.nixlore.dev>
In-Reply-To: <215482@nixpkgs.nixlore.dev>
References: <215482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215482/commits/0ca947e125c56e01d2b0471eaebb60902a2c412a
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/k3s/default.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/nixos/tests/k3s/default.nix b/nixos/tests/k3s/default.nix
index 453a96439d8d..e168f8233c76 100644
--- a/nixos/tests/k3s/default.nix
+++ b/nixos/tests/k3s/default.nix
@@ -3,15 +3,7 @@
 , lib ? pkgs.lib
 }:
 let
-  allK3s = {
-    inherit (pkgs)
-      k3s
-      k3s_1_23
-      k3s_1_24
-      k3s_1_25
-      k3s_1_26
-      ;
-  };
+  allK3s = lib.filterAttrs (n: _: lib.strings.hasPrefix "k3s_" n) pkgs;
 in
 {
   # Run a single node k3s cluster and verify a pod can run
