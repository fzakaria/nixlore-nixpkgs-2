From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] redo-sh: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 20:38:43 +0000
Message-ID: <602014.patch.48f1f2f042ba@nixpkgs.nixlore.dev>
In-Reply-To: <602014@nixpkgs.nixlore.dev>
References: <602014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602014/commits/48f1f2f042ba8b01c0bfb2be16c272284ff067db
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1adc4fdf176821b6138c97c54839abbecd05f7e1)
---
 pkgs/by-name/re/redo-sh/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/re/redo-sh/package.nix b/pkgs/by-name/re/redo-sh/package.nix
index 0ee857ea57e5..3cf10ac21120 100644
--- a/pkgs/by-name/re/redo-sh/package.nix
+++ b/pkgs/by-name/re/redo-sh/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   makeWrapper,
+  bashNonInteractive,
   coreutils,
 }:
 
@@ -15,8 +16,14 @@ stdenv.mkDerivation {
     hash = "sha256-h9C/8ti8TBRM66OLYOk+TotwmDCIZBRvJ0tJKdYAwaQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebangs of the wrapped redo scripts
+  buildInputs = [ bashNonInteractive ];
+
   sourceRoot = ".";
 
   installPhase = ''
