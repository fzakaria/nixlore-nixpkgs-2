From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pam-reattach: cleanup
Date: Sat, 10 Dec 2022 17:18:06 +0000
Message-ID: <205509.patch.08abeb402bd7@nixpkgs.nixlore.dev>
In-Reply-To: <205509@nixpkgs.nixlore.dev>
References: <205509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205509/commits/08abeb402bd7e6f62bef44f226474421413db6ad
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/pam-reattach/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/darwin/pam-reattach/default.nix b/pkgs/os-specific/darwin/pam-reattach/default.nix
index 03d0547fc167..0814e635af41 100644
--- a/pkgs/os-specific/darwin/pam-reattach/default.nix
+++ b/pkgs/os-specific/darwin/pam-reattach/default.nix
@@ -1,12 +1,5 @@
 { lib, stdenv, fetchFromGitHub, cmake, openpam, darwin }:
 
-let
-  sdk =
-    if stdenv.isAarch64
-    then null
-    else darwin.apple_sdk.sdk;
-in
-
 stdenv.mkDerivation rec {
   pname = "pam_reattach";
   version = "1.3";
@@ -26,12 +19,10 @@ stdenv.mkDerivation rec {
         "arm64"
     }"
     "-DENABLE_CLI=ON"
-  ]
-  ++ lib.optional (sdk != null)
-    "-DCMAKE_LIBRARY_PATH=${sdk}/usr/lib";
+  ] ++ lib.optional stdenv.isAarch64 "-DCMAKE_LIBRARY_PATH=${darwin.apple_sdk.sdk}/usr/lib";
 
   buildInputs = [ openpam ]
-    ++ lib.optional (sdk != null) sdk;
+    ++ lib.optional stdenv.isAarch64 darwin.apple_sdk.sdk;
 
   nativeBuildInputs = [ cmake ];
 
