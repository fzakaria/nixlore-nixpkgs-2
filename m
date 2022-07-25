From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] soapyrtlsdr: use overlay-style mkDerivation
Date: Mon, 25 Jul 2022 01:39:37 +0000
Message-ID: <182762.patch.b4e5d045184f@nixpkgs.nixlore.dev>
In-Reply-To: <182762@nixpkgs.nixlore.dev>
References: <182762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182762/commits/b4e5d045184f7bcac6260fbea51606d5c39b7dec
X-GitHub-Login: luizribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../radio/soapyrtlsdr/default.nix             | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/radio/soapyrtlsdr/default.nix b/pkgs/applications/radio/soapyrtlsdr/default.nix
index 5761741234a7..fe055b808a38 100644
--- a/pkgs/applications/radio/soapyrtlsdr/default.nix
+++ b/pkgs/applications/radio/soapyrtlsdr/default.nix
@@ -1,18 +1,20 @@
-{ lib, stdenv, fetchFromGitHub, cmake, pkg-config
-, rtl-sdr, soapysdr
-} :
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, rtl-sdr
+, soapysdr
+}:
 
-let
-  version = "0.3.3";
-
-in stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "soapyrtlsdr";
-  inherit version;
+  version = "0.3.3";
 
   src = fetchFromGitHub {
     owner = "pothosware";
     repo = "SoapyRTLSDR";
-    rev = "soapy-rtl-sdr-${version}";
+    rev = "soapy-rtl-sdr-${finalAttrs.version}";
     sha256 = "sha256-IapdrBE8HhibY52Anm76/mVAoA0GghwnRCxxfGkyLTw=";
   };
 
@@ -28,4 +30,4 @@ in stdenv.mkDerivation {
     maintainers = with maintainers; [ ragge ];
     platforms = platforms.unix;
   };
-}
+})
