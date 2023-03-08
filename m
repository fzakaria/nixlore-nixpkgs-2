From: =?utf-8?q?Karel_Ko=C4=8D=C3=AD?= <cynerd@email.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdp-tools: use emacs-nox for build to prevent cross compilation issues
Date: Wed, 08 Mar 2023 19:28:47 +0000
Message-ID: <220198.patch.fbb1b6b11ffa@nixpkgs.nixlore.dev>
In-Reply-To: <220198@nixpkgs.nixlore.dev>
References: <220198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220198/commits/fbb1b6b11ffad4be1dd54a3cffd373b670e72fce
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The emacs-nox package fails to build with target set to armv7l but
xdp-tools does not need it to be able to work with correct target. It is
only used to generate man pages and for that we can use build package.
---
 pkgs/tools/networking/xdp-tools/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/xdp-tools/default.nix b/pkgs/tools/networking/xdp-tools/default.nix
index 12c0647bf4c5..45b557e2739b 100644
--- a/pkgs/tools/networking/xdp-tools/default.nix
+++ b/pkgs/tools/networking/xdp-tools/default.nix
@@ -33,12 +33,14 @@ stdenv.mkDerivation rec {
     zlib
   ];
 
+  depsBuildBuild = [
+    emacs-nox # to generate man pages from .org
+  ];
   nativeBuildInputs = [
     llvmPackages.clang
     llvmPackages.llvm
     pkg-config
     m4
-    emacs-nox # to generate man pages from .org
     nukeReferences
   ];
   nativeCheckInputs = [
