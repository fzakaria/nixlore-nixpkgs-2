From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsi686Linux.webrtc-audio-processing_1: upbreak on x86_62 by passing -msse2
Date: Mon, 18 Sep 2023 07:22:22 +0000
Message-ID: <255833.patch.cc02bb17531d@nixpkgs.nixlore.dev>
In-Reply-To: <255833@nixpkgs.nixlore.dev>
References: <255833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255833/commits/cc02bb17531d2a5bf162ca69505673f7ec4e460c
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pipewire` recently gon `webrtc-audio-processsing_1` dependency broken
on `x86_32`. Let's unbreak it by passing `-msse2`. Otheriwise `wine`
fails the eval as:

```
       error: Package ‘webrtc-audio-processing-1.3’ in pkgs/development/libraries/webrtc-audio-processing/default.nix:35 is marked as broken, refusing to evaluate.
```
---
 .../libraries/webrtc-audio-processing/default.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/webrtc-audio-processing/default.nix b/pkgs/development/libraries/webrtc-audio-processing/default.nix
index 6eabc9e19c96..c20b6002658c 100644
--- a/pkgs/development/libraries/webrtc-audio-processing/default.nix
+++ b/pkgs/development/libraries/webrtc-audio-processing/default.nix
@@ -29,6 +29,9 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ ApplicationServices ]);
+  # Unconditionally uses SSE intrinsics on i686:
+  #   https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/issues/5
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isi686 "-msse2";
 
   meta = with lib; {
     homepage = "https://www.freedesktop.org/software/pulseaudio/webrtc-audio-processing";
@@ -36,8 +39,5 @@ stdenv.mkDerivation rec {
     license = licenses.bsd3;
     # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/master/webrtc/rtc_base/system/arch.h
     platforms = intersectLists platforms.unix (platforms.aarch64 ++ platforms.mips ++ platforms.riscv ++ platforms.x86);
-    # attempts to inline 256bit AVX instructions on x86
-    # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/issues/5
-    broken = stdenv.isx86_32;
   };
 }
