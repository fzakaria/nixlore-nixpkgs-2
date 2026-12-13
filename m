From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ma: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 20:38:41 +0000
Message-ID: <602014.patch.475ab0c2f3d1@nixpkgs.nixlore.dev>
In-Reply-To: <602014@nixpkgs.nixlore.dev>
References: <602014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602014/commits/475ab0c2f3d1e453e70283f5197836c7ba1cf7c4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5b160b603a2ceabb203259e7b583290aca0313db)
---
 pkgs/by-name/ma/ma/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ma/ma/package.nix b/pkgs/by-name/ma/ma/package.nix
index ec177d76958d..ac94c9348944 100644
--- a/pkgs/by-name/ma/ma/package.nix
+++ b/pkgs/by-name/ma/ma/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   tclPackages,
   fetchurl,
 }:
@@ -18,7 +19,11 @@ stdenv.mkDerivation {
     substituteInPlace ./build --replace-fail cc ${lib.getExe stdenv.cc}
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
+    bashNonInteractive # Shebangs of awd and win
     tclPackages.tk
   ];
 
