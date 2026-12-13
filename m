From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fast-hdbscan: disable plscan_matrix cannot-link tests on aarch64
Date: Sun, 13 Dec 2026 21:07:23 +0000
Message-ID: <602040.patch.c632cbe7e293@nixpkgs.nixlore.dev>
In-Reply-To: <602040@nixpkgs.nixlore.dev>
References: <602040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602040/commits/c632cbe7e29320f5cf282a6cd74e58810cf611c4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fast-hdbscan/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/fast-hdbscan/default.nix b/pkgs/development/python-modules/fast-hdbscan/default.nix
index 9e6407778755..67dddc5ceb15 100644
--- a/pkgs/development/python-modules/fast-hdbscan/default.nix
+++ b/pkgs/development/python-modules/fast-hdbscan/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   nix-update-script,
@@ -40,6 +41,11 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isAarch64 [
+    # Fail on aarch64 (Linux and Darwin) because of numerical differences in the cannot-link constraints
+    "test_cannot_link_knn_graph_path and plscan_matrix"
+  ];
+
   preCheck = ''
     export NUMBA_CACHE_DIR=$(mktemp -d)
   '';
