From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] mathematica: add missing arguments to old definitions
Date: Mon, 09 May 2022 06:41:57 +0000
Message-ID: <172136.patch.0348da5146b6@nixpkgs.nixlore.dev>
In-Reply-To: <172136@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136/commits/0348da5146b63bd9461d841f98f28b9bdb5c8b75
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/mathematica/10.nix | 3 ++-
 pkgs/applications/science/math/mathematica/11.nix | 2 ++
 pkgs/applications/science/math/mathematica/9.nix  | 4 ++++
 3 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/mathematica/10.nix b/pkgs/applications/science/math/mathematica/10.nix
index 940d842b1c02..28defa37c3b7 100644
--- a/pkgs/applications/science/math/mathematica/10.nix
+++ b/pkgs/applications/science/math/mathematica/10.nix
@@ -2,7 +2,7 @@
 , coreutils
 , patchelf
 , requireFile
-, meta, src, version
+, lang, meta, name, src, version
 , alsa-lib
 , fontconfig
 , freetype
@@ -15,6 +15,7 @@
 , xorg
 , libxml2
 , libuuid
+, cudaSupport, cudaPackages
 }:
 
 let
diff --git a/pkgs/applications/science/math/mathematica/11.nix b/pkgs/applications/science/math/mathematica/11.nix
index ee232743276e..1de0fd592eb1 100644
--- a/pkgs/applications/science/math/mathematica/11.nix
+++ b/pkgs/applications/science/math/mathematica/11.nix
@@ -3,6 +3,7 @@
 , patchelf
 , requireFile
 , callPackage
+, lang
 , meta
 , name
 , src
@@ -25,6 +26,7 @@
 , lang ? "en"
 , libGL
 , libGLU
+, cudaSupport, cudaPackages
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/applications/science/math/mathematica/9.nix b/pkgs/applications/science/math/mathematica/9.nix
index 227e55d99b76..32c0850063a2 100644
--- a/pkgs/applications/science/math/mathematica/9.nix
+++ b/pkgs/applications/science/math/mathematica/9.nix
@@ -1,6 +1,8 @@
 { lib
 , stdenv
+, lang
 , meta
+, name
 , src
 , version
 , coreutils
@@ -16,6 +18,8 @@
 , openssl
 , unixODBC
 , xorg
+, cudaSupport
+, cudaPackages
 }:
 
 let
