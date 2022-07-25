From: "Luiz Ribeiro" <luizribeiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] soapyrtlsdr: Fix build on Darwin
Date: Mon, 25 Jul 2022 01:42:12 +0000
Message-ID: <182763.patch.47e3779370c3@nixpkgs.nixlore.dev>
In-Reply-To: <182763@nixpkgs.nixlore.dev>
References: <182763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182763/commits/47e3779370c3098a80c6e644366bbc1505a27d05
X-GitHub-Login: luizribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/soapyrtlsdr/default.nix | 5 +++--
 pkgs/top-level/all-packages.nix                 | 5 ++++-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/radio/soapyrtlsdr/default.nix b/pkgs/applications/radio/soapyrtlsdr/default.nix
index 5761741234a7..af7c065b019d 100644
--- a/pkgs/applications/radio/soapyrtlsdr/default.nix
+++ b/pkgs/applications/radio/soapyrtlsdr/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, cmake, pkg-config
-, rtl-sdr, soapysdr
+, rtl-sdr, soapysdr, libobjc, IOKit, Security
 } :
 
 let
@@ -17,7 +17,8 @@ in stdenv.mkDerivation {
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
 
