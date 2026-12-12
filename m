From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] silice: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:31:54 +0000
Message-ID: <601267.patch.c517fd7b60fc@nixpkgs.nixlore.dev>
In-Reply-To: <601267@nixpkgs.nixlore.dev>
References: <601267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601267/commits/c517fd7b60fc01f148f2283e53761fccf13e59bf
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silice/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/si/silice/package.nix b/pkgs/by-name/si/silice/package.nix
index ba36f83afc6c..c2de91ee4383 100644
--- a/pkgs/by-name/si/silice/package.nix
+++ b/pkgs/by-name/si/silice/package.nix
@@ -1,5 +1,6 @@
 {
   stdenv,
+  bashNonInteractive,
   fetchFromGitHub,
   lib,
   cmake,
@@ -29,6 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -37,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     libuuid
+    bashNonInteractive # Shebangs of the board scripts under frameworks
   ];
   propagatedBuildInputs = [
     (python3.withPackages (p: [
