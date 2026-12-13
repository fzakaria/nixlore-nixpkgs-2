From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lis: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:33:34 +0000
Message-ID: <602055.patch.ab0df226d6ed@nixpkgs.nixlore.dev>
In-Reply-To: <602055@nixpkgs.nixlore.dev>
References: <602055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602055/commits/ab0df226d6edef68fe3ba1299b3031c992b6615c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lis/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/lis/package.nix b/pkgs/by-name/li/lis/package.nix
index 16f1498b2c9d..38cf4946f1e0 100644
--- a/pkgs/by-name/li/lis/package.nix
+++ b/pkgs/by-name/li/lis/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchzip,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,6 +14,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-JFiMZjeov/4tbl2Gaiz2ibrP2jAdXicLdQ548wsgvkg=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of the example test scripts test.sh and defs
+  buildInputs = [ bashNonInteractive ];
+
   enableParallelBuilding = true;
 
   meta = {
