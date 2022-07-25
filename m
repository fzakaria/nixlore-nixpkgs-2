From: "iagocq" <18238046+iagocq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gr-gsm: 2016-08-25 -> 2021-05-05
Date: Mon, 25 Jul 2022 00:14:57 +0000
Message-ID: <182749.patch.5b01cef93eee@nixpkgs.nixlore.dev>
In-Reply-To: <182749@nixpkgs.nixlore.dev>
References: <182749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182749/commits/5b01cef93eee2d7a4461df3dc7fc57941002d8ba
X-GitHub-Login: iagocq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnuradio-modules/gsm/default.nix          | 21 +++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/gnuradio-modules/gsm/default.nix b/pkgs/development/gnuradio-modules/gsm/default.nix
index 835c5456668c..432a51aa31b0 100644
--- a/pkgs/development/gnuradio-modules/gsm/default.nix
+++ b/pkgs/development/gnuradio-modules/gsm/default.nix
@@ -10,18 +10,26 @@
 , python
 , libosmocore
 , osmosdr
+, thrift
+, gmp
+, fftwFloat
+, gnuradio
 }:
 
 mkDerivation {
   pname = "gr-gsm";
-  version = "2016-08-25";
+  version = "2021-05-05";
   src = fetchFromGitHub {
     owner = "ptrkrysik";
     repo = "gr-gsm";
-    rev = "3ca05e6914ef29eb536da5dbec323701fbc2050d";
-    sha256 = "13nnq927kpf91iqccr8db9ripy5czjl5jiyivizn6bia0bam2pvx";
+    rev = "2de47e28ce1fb9a518337bfc0add36c8e3cff5eb";
+    sha256 = "sha256-OD3sVBBG+OoJ2f5CJ6KcdpVCgJWNdDjA9kiIuTklyPc=";
   };
-  disabledForGRafter = "3.8";
+  disabledForGRafter = "3.9";
+
+  # grcc complains about grgsm_livemon being an invalid block
+  # so just don't try to compile it
+  cmakeFlags = [ "-DENABLE_GRCC=OFF" ];
 
   nativeBuildInputs = [
     cmake
@@ -36,6 +44,11 @@ mkDerivation {
     boost
     libosmocore
     osmosdr
+    gmp
+    fftwFloat
+  ] ++ lib.optionals (gnuradio.hasFeature "gr-ctrlport") [
+    thrift
+    python.pkgs.thrift
   ];
 
   meta = with lib; {
