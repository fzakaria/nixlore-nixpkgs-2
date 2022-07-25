From: "Luiz Ribeiro" <luizribeiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] soapyrtlsdr: fix build on Darwin
Date: Mon, 25 Jul 2022 01:39:38 +0000
Message-ID: <182762.patch.b03edd851cff@nixpkgs.nixlore.dev>
In-Reply-To: <182762@nixpkgs.nixlore.dev>
References: <182762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182762/commits/b03edd851cff4c7d47023ad1757b674b0f492ddc
X-GitHub-Login: luizribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/soapyrtlsdr/default.nix | 6 +++++-
 pkgs/top-level/all-packages.nix                 | 5 ++++-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/soapyrtlsdr/default.nix b/pkgs/applications/radio/soapyrtlsdr/default.nix
index fe055b808a38..d93bb02632ff 100644
--- a/pkgs/applications/radio/soapyrtlsdr/default.nix
+++ b/pkgs/applications/radio/soapyrtlsdr/default.nix
@@ -5,6 +5,9 @@
 , pkg-config
 , rtl-sdr
 , soapysdr
+, libobjc
+, IOKit
+, Security
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,7 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [ rtl-sdr soapysdr ];
+  buildInputs = [ rtl-sdr soapysdr ]
+    ++ lib.optionals stdenv.isDarwin [ libobjc IOKit Security ];
 
   cmakeFlags = [ "-DSoapySDR_DIR=${soapysdr}/share/cmake/SoapySDR/" ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b46e3945855..de0ab6bb02cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21100,7 +21100,10 @@ with pkgs;
     ];
   };
 
-  soapyrtlsdr = callPackage ../applications/radio/soapyrtlsdr { };
+  soapyrtlsdr = callPackage ../applications/radio/soapyrtlsdr {
+    inherit (darwin) libobjc;
+    inherit (darwin.apple_sdk.frameworks) IOKit Security;
+  };
 
   soapyuhd = callPackage ../applications/radio/soapyuhd { };
 
