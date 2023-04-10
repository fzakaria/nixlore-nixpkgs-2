From: "Tim Kleinschmidt" <tim.kleinschmidt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gex: 0.3.3 -> 0.3.8
Date: Mon, 10 Apr 2023 07:46:18 +0000
Message-ID: <225549.patch.801edaba2064@nixpkgs.nixlore.dev>
In-Reply-To: <225549@nixpkgs.nixlore.dev>
References: <225549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225549/commits/801edaba206460847a719fe8e3772e234eef26a2
X-GitHub-Login: Azd325
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing inputs for

error: failed to run custom build command for `openssl-sys v0.9.75`
error: failed to run custom build command for `libgit2-sys v0.14.0+1.5.0`
---
 .../applications/version-management/gex/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/gex/default.nix b/pkgs/applications/version-management/gex/default.nix
index dbcc63419b75..53ec1f060970 100644
--- a/pkgs/applications/version-management/gex/default.nix
+++ b/pkgs/applications/version-management/gex/default.nix
@@ -2,20 +2,27 @@
 , stdenv
 , rustPlatform
 , fetchFromGitHub
+, pkg-config
+, openssl
+# waiting on gex to update to libgit2-sys >= 0.15
+, libgit2_1_5
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "gex";
-  version = "0.3.3";
+  version = "0.3.8";
 
   src = fetchFromGitHub {
     owner = "Piturnah";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-oUcQKpZqqb8wZDpdFfpxLpwdfQlokJE5bsoPwxh+JMM=";
+    hash = "sha256-pjyS0H25wdcexpzZ2vVzGTwDPzyvA9PDgzz81yLGTOY=";
   };
 
-  cargoHash = "sha256-ZFrIlNysjlXI8n78N2Hkff6gAplipxSQXUWG8HJq8fs=";
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl libgit2_1_5 ];
+
+  cargoHash = "sha256-+FwXm3QN9bt//dWqzkBzsGigyl1SSY4/P29QtV75V6M=";
 
   meta = with lib; {
     description = "Git Explorer: cross-platform git workflow improvement tool inspired by Magit";
