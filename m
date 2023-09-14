From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] webrtc-audio-processing: Fetch patch for big-endian support
Date: Thu, 14 Sep 2023 17:09:29 +0000
Message-ID: <255148.patch.35691d23f2c9@nixpkgs.nixlore.dev>
In-Reply-To: <255148@nixpkgs.nixlore.dev>
References: <255148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255148/commits/35691d23f2c9e029965dcdbf81eda13ecf260347
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/webrtc-audio-processing/0.3.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/webrtc-audio-processing/0.3.nix b/pkgs/development/libraries/webrtc-audio-processing/0.3.nix
index 30e2a343e2d0..a1bd7ea4b7a3 100644
--- a/pkgs/development/libraries/webrtc-audio-processing/0.3.nix
+++ b/pkgs/development/libraries/webrtc-audio-processing/0.3.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, darwin }:
+{ lib, stdenv, fetchurl, fetchpatch, darwin }:
 
 stdenv.mkDerivation rec {
   pname = "webrtc-audio-processing";
@@ -14,6 +14,12 @@ stdenv.mkDerivation rec {
   patches = [
     ./enable-riscv.patch
     ./enable-powerpc.patch
+    # big-endian support, from https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/issues/127
+    (fetchpatch {
+      name = "0001-webrtc-audio-processing-big-endian.patch";
+      url = "https://gitlab.freedesktop.org/pulseaudio/pulseaudio/uploads/2994c0512aaa76ebf41ce11c7b9ba23e/webrtc-audio-processing-0.2-big-endian.patch";
+      hash = "sha256-zVAj9H8SJureQd0t5O5v1je4ia8/gHJOXYxuEBEB6gg=";
+    })
   ];
 
   buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ ApplicationServices ]);
