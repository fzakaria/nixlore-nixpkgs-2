From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tkdiff: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:48:45 +0000
Message-ID: <602061.patch.07139e97970a@nixpkgs.nixlore.dev>
In-Reply-To: <602061@nixpkgs.nixlore.dev>
References: <602061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602061/commits/07139e97970a020f14041262600ec30a2864426b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkdiff/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/tk/tkdiff/package.nix b/pkgs/by-name/tk/tkdiff/package.nix
index e04905eee2d3..99270d53bd75 100644
--- a/pkgs/by-name/tk/tkdiff/package.nix
+++ b/pkgs/by-name/tk/tkdiff/package.nix
@@ -1,4 +1,5 @@
 {
+  bashNonInteractive,
   diffutils,
   fetchzip,
   lib,
@@ -18,8 +19,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-fBPeXL6G9LZZHIapj/lncNrUU02ocnqDOOJfvlKIyRA=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeBinaryWrapper ];
 
+  # Shebang of tkdiff
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     runHook preInstall
 
