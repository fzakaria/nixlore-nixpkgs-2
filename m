From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] webrtc-audio-processing: 0.3.1 -> 0.1
Date: Sun, 07 Feb 2021 11:48:58 +0000
Message-ID: <112293.patch.85114a73fb47@nixpkgs.nixlore.dev>
In-Reply-To: <112293@nixpkgs.nixlore.dev>
References: <112293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112293/commits/85114a73fb47d49bfaf3be3a85ae649ce12a7dac
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/webrtc-audio-processing/default.nix    | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/webrtc-audio-processing/default.nix b/pkgs/development/libraries/webrtc-audio-processing/default.nix
index efd2ce3b1fcc..1472960b82ff 100644
--- a/pkgs/development/libraries/webrtc-audio-processing/default.nix
+++ b/pkgs/development/libraries/webrtc-audio-processing/default.nix
@@ -1,14 +1,16 @@
-{ lib, stdenv, fetchurl, darwin }:
+{ lib, stdenv, fetchurl, darwin, meson, abseil-cpp, ninja }:
 
 stdenv.mkDerivation rec {
-  name = "webrtc-audio-processing-0.3.1";
+  name = "webrtc-audio-processing-1.0";
 
   src = fetchurl {
-    url = "https://freedesktop.org/software/pulseaudio/webrtc-audio-processing/${name}.tar.xz";
-    sha256 = "1gsx7k77blfy171b6g3m0k0s0072v6jcawhmx1kjs9w5zlwdkzd0";
+    url = "https://freedesktop.org/software/pulseaudio/webrtc-audio-processing/${name}.tar.gz";
+    sha256 = "0vwkw5xw8l37f5vbzbkipjsf03r7b8nnrfbfbhab8bkvf79306j4";
   };
 
-  buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ ApplicationServices ]);
+  buildInputs = [ meson abseil-cpp ninja ] ++
+    lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks;
+      [ ApplicationServices ]);
 
   patchPhase = lib.optionalString stdenv.hostPlatform.isMusl ''
     substituteInPlace webrtc/base/checks.cc --replace 'defined(__UCLIBC__)' 1
