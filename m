From: "Gauvain 'GovanifY' Roussel-Tarbouriech" <gauvain@govanify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbluray: backport bugfix
Date: Sat, 27 Aug 2022 17:18:02 +0000
Message-ID: <188520.patch.e94c67084c1b@nixpkgs.nixlore.dev>
In-Reply-To: <188520@nixpkgs.nixlore.dev>
References: <188520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188520/commits/e94c67084c1bc7e2e9b89ab051a63dc6a155f32f
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libbluray/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libbluray/default.nix b/pkgs/development/libraries/libbluray/default.nix
index 8217d42f0d9a..f987e7c6497f 100644
--- a/pkgs/development/libraries/libbluray/default.nix
+++ b/pkgs/development/libraries/libbluray/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkg-config, fontconfig, autoreconfHook, DiskArbitration
+{ lib, stdenv, fetchurl, fetchpatch, pkg-config, fontconfig, autoreconfHook, DiskArbitration
 , withJava ? false, jdk, ant
 , withAACS ? false, libaacs
 , withBDplus ? false, libbdplus
@@ -20,6 +20,16 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./BDJ-JARFILE-path.patch
+    (fetchpatch {
+      name = "Initial-support-for-Java-18.patch";
+      url = "https://code.videolan.org/videolan/libbluray/-/commit/3187c3080096e107f0a27eed1843232b58342577.patch";
+      hash = "sha256-2TSciAoPzELkgmFGB38h1RgynOCJueyCL8hIADxAPHo=";
+    })
+    (fetchpatch {
+      name = "bd-j-BDJSecurityManager-Change-setSecurityManager-de.patch";
+      url = "https://code.videolan.org/videolan/libbluray/-/commit/9a2d23d049760ef9cc9661ff90011a84d90368f1.patch";
+      hash = "sha256-xCc2h5ocXCqnpVMPQaybT2Ncs2YOzifQ0mlCCUhYlc8=";
+    })
   ];
 
   nativeBuildInputs = [ pkg-config autoreconfHook ]
