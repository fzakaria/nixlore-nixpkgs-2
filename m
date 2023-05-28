From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libheif: add patch for CVE-2023-29659
Date: Sun, 28 May 2023 15:24:19 +0000
Message-ID: <234638.patch.0a1e1f737075@nixpkgs.nixlore.dev>
In-Reply-To: <234638@nixpkgs.nixlore.dev>
References: <234638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234638/commits/0a1e1f73707557be215c73afb2581bb01b92c75a
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libheif/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/libheif/default.nix b/pkgs/development/libraries/libheif/default.nix
index 45c04b857f76..e86309d23485 100644
--- a/pkgs/development/libraries/libheif/default.nix
+++ b/pkgs/development/libraries/libheif/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , autoreconfHook
 , pkg-config
 , dav1d
@@ -32,6 +33,14 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-MvCiVAHM9C/rxeh6f9Bd13GECc2ladEP7Av7y3eWDcY=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2023-29659.patch";
+      url = "https://github.com/strukturag/libheif/commit/e05e15b57a38ec411cb9acb38512a1c36ff62991.patch";
+      sha256 = "sha256-CobaQnSiNboQAlBTpsNS3TYIqnjTQLShZYCd3ZcGDo0=";
+    })
+  ];
+
   nativeBuildInputs = [ autoreconfHook pkg-config ];
   buildInputs = [ dav1d rav1e libde265 x265 libpng libjpeg libaom ];
 
