From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scream: optional `pcapSupport`
Date: Mon, 03 Apr 2023 16:24:16 +0000
Message-ID: <224493.patch.8b601a118f40@nixpkgs.nixlore.dev>
In-Reply-To: <224493@nixpkgs.nixlore.dev>
References: <224493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224493/commits/8b601a118f40349c5507a0dee8366d0e32d6252c
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/scream/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/scream/default.nix b/pkgs/applications/audio/scream/default.nix
index 735faba8f05b..6d2eae52e5e8 100644
--- a/pkgs/applications/audio/scream/default.nix
+++ b/pkgs/applications/audio/scream/default.nix
@@ -2,6 +2,7 @@
 , alsaSupport ? stdenv.isLinux, alsa-lib
 , pulseSupport ? config.pulseaudio or stdenv.isLinux, libpulseaudio
 , jackSupport ? false, libjack2, soxr
+, pcapSupport ? false, libpcap
 }:
 
 stdenv.mkDerivation rec {
@@ -17,13 +18,15 @@ stdenv.mkDerivation rec {
 
   buildInputs = lib.optional pulseSupport libpulseaudio
     ++ lib.optionals jackSupport [ libjack2 soxr ]
-    ++ lib.optional alsaSupport alsa-lib;
+    ++ lib.optional alsaSupport alsa-lib
+    ++ lib.optional pcapSupport libpcap;
   nativeBuildInputs = [ cmake pkg-config ];
 
   cmakeFlags = [
     "-DPULSEAUDIO_ENABLE=${if pulseSupport then "ON" else "OFF"}"
     "-DALSA_ENABLE=${if alsaSupport then "ON" else "OFF"}"
     "-DJACK_ENABLE=${if jackSupport then "ON" else "OFF"}"
+    "-DPCAP_ENABLE=${if pcapSupport then "ON" else "OFF"}"
   ];
 
   cmakeDir = "../Receivers/unix";
