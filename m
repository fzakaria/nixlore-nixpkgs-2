From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-one-mono: 1.2.0 -> 1.2.1
Date: Fri, 28 Jul 2023 15:34:04 +0000
Message-ID: <245897.patch.94e11979606c@nixpkgs.nixlore.dev>
In-Reply-To: <245897@nixpkgs.nixlore.dev>
References: <245897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245897/commits/94e11979606c51db10cf50ae700c44354516174d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: drupol <pol.dellaiera@protonmail.com>
(cherry picked from commit 30dbe2195975b933e7f54dc11bb91567184e92b7)
---
 pkgs/data/fonts/intel-one-mono/default.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/data/fonts/intel-one-mono/default.nix b/pkgs/data/fonts/intel-one-mono/default.nix
index c7e5ab5ae29a..1708534c6377 100644
--- a/pkgs/data/fonts/intel-one-mono/default.nix
+++ b/pkgs/data/fonts/intel-one-mono/default.nix
@@ -1,17 +1,17 @@
-{ lib, stdenvNoCC, fetchurl, unzip}:
+{ lib, stdenvNoCC, fetchurl, unzip }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "intel-one-mono";
-  version = "1.2.0";
+  version = "1.2.1";
 
   srcs = [
     (fetchurl {
-      url = "https://github.com/intel/intel-one-mono/releases/download/V${version}/otf.zip";
-      sha256 = "sha256-VnXIaW77dRXvXB1Vr01xRQDMECltwzF/RMqGgAWnu5M=";
-     })
+      url = "https://github.com/intel/intel-one-mono/releases/download/V${finalAttrs.version}/otf.zip";
+      hash = "sha256-RBJwIUkmAZIRaIEWUxFZlRMfFTUFdLbHCMRkagU0gU0=";
+    })
     (fetchurl {
-      url = "https://github.com/intel/intel-one-mono/releases/download/V${version}/ttf.zip";
-      sha256 = "sha256-kaz0DePeO8nvKVonYJhs5f2+ps/5Xo5psjg1hoxzaiU=";
+      url = "https://github.com/intel/intel-one-mono/releases/download/V${finalAttrs.version}/ttf.zip";
+      hash = "sha256-DV/PT+P+GGq/ejS5cx5ENuCy+iiE32AMOirwuTCP3vY=";
     })
   ];
 
@@ -31,9 +31,9 @@ stdenvNoCC.mkDerivation rec {
   meta = with lib; {
     description = "Intel One Mono, an expressive monospaced font family that’s built with clarity, legibility, and the needs of developers in mind";
     homepage = "https://github.com/intel/intel-one-mono";
-    changelog = "https://github.com/intel/intel-one-mono/releases/tag/V${version}";
+    changelog = "https://github.com/intel/intel-one-mono/releases/tag/V${finalAttrs.version}";
     license = licenses.ofl;
-    maintainers = [ maintainers.simoneruffini];
+    maintainers = [ maintainers.simoneruffini ];
     platforms = platforms.all;
   };
-}
+})
