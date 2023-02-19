From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gst_all_1.gst-plugins-good: allow rpicamsrc on 32-bit ARM
Date: Sun, 19 Feb 2023 05:20:02 +0000
Message-ID: <217085.patch.ffed6bb86210@nixpkgs.nixlore.dev>
In-Reply-To: <217085@nixpkgs.nixlore.dev>
References: <217085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217085/commits/ffed6bb86210102427d5014be53a5c6631a1d0f5
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rpicamsrc is supported on 32-bit ARM as well, but this was not allowed by the
assertion.
---
 pkgs/development/libraries/gstreamer/good/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index aabd0058b260..4f677cb64b9e 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -45,7 +45,7 @@
 , enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform, hotdoc
 }:
 
-assert raspiCameraSupport -> (stdenv.isLinux && stdenv.isAarch64);
+assert raspiCameraSupport -> (stdenv.isLinux && (stdenv.isAarch32 || stdenv.isAarch64));
 
 stdenv.mkDerivation rec {
   pname = "gst-plugins-good";
