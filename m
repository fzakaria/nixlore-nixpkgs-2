From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freenect: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:30:32 +0000
Message-ID: <602054.patch.83564ee2fda3@nixpkgs.nixlore.dev>
In-Reply-To: <602054@nixpkgs.nixlore.dev>
References: <602054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602054/commits/83564ee2fda350513e566d4a3a95d7ffb375d524
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freenect/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fr/freenect/package.nix b/pkgs/by-name/fr/freenect/package.nix
index 4f7d2fc8a9dc..56f27d30e875 100644
--- a/pkgs/by-name/fr/freenect/package.nix
+++ b/pkgs/by-name/fr/freenect/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  bashNonInteractive,
   cmake,
   libusb1,
   pkg-config,
@@ -23,6 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-PpJGFWrlQ5sK7TJxQNoPujw1MxWRjphvblwOqnF+mSg=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     libusb1
     libglut
@@ -30,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libxi
     libxmu
+    bashNonInteractive # Shebang of fakenect
   ];
 
   nativeBuildInputs = [
