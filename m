From: "Philipp Mildenberger" <philipp@mildenberger.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shntool: add patch for WAVE Extensible Format support to support 24 bit flac files
Date: Fri, 28 Jul 2023 15:30:28 +0000
Message-ID: <245895.patch.3f4ef7323f6e@nixpkgs.nixlore.dev>
In-Reply-To: <245895@nixpkgs.nixlore.dev>
References: <245895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245895/commits/3f4ef7323f6eaf0f921b6834a246d9c4db529905
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/shntool/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/shntool/default.nix b/pkgs/applications/audio/shntool/default.nix
index 8b4f736ab1c3..f056632b149f 100644
--- a/pkgs/applications/audio/shntool/default.nix
+++ b/pkgs/applications/audio/shntool/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, flac }:
+{ lib, stdenv, fetchpatch, fetchurl, flac }:
 
 stdenv.mkDerivation {
   version = "3.0.10";
@@ -11,6 +11,11 @@ stdenv.mkDerivation {
 
   buildInputs = [ flac ];
 
+  patches = fetchpatch {
+    url = "https://salsa.debian.org/debian/shntool/-/raw/57efcd7b34c2107dd785c11d79dfcd4520b2bc41/debian/patches/950803.patch?inline=false";
+    sha256 = "sha256:0rlybjm6qf3ydqr44ns4yg4hwi4jhq237a5p6ph2v7s0630c90i9";
+  };
+
   meta = {
     description = "Multi-purpose WAVE data processing and reporting utility";
     homepage = "http://www.etree.org/shnutils/shntool/";
