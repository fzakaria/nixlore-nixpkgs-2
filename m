From: "Jichao Ouyang" <oyanglulu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mdbook-plantuml: inherit CoreServices from toplevel
Date: Thu, 04 Nov 2021 10:13:49 +0000
Message-ID: <144594.patch.249bb380dfd4@nixpkgs.nixlore.dev>
In-Reply-To: <144594@nixpkgs.nixlore.dev>
References: <144594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144594/commits/249bb380dfd4b5c5f15cdbc0c9b69b49ecb3d6ba
X-GitHub-Login: jcouyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/mdbook-plantuml/default.nix | 9 +++++----
 pkgs/top-level/all-packages.nix             | 4 +++-
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/text/mdbook-plantuml/default.nix b/pkgs/tools/text/mdbook-plantuml/default.nix
index 3580c362afac..9ded4e4c124b 100644
--- a/pkgs/tools/text/mdbook-plantuml/default.nix
+++ b/pkgs/tools/text/mdbook-plantuml/default.nix
@@ -1,4 +1,5 @@
-{ lib, fetchFromGitHub, stdenv, rustPlatform, darwin, pkg-config, openssl, libiconv }:
+{ lib, fetchFromGitHub, stdenv, rustPlatform, darwin, pkg-config, openssl
+, libiconv, CoreServices }:
 
 rustPlatform.buildRustPackage rec {
   pname = "mdbook-plantuml";
@@ -16,11 +17,11 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ openssl.dev ]
-    ++ (lib.optionals stdenv.isDarwin
-      [ darwin.apple_sdk.frameworks.CoreServices ]);
+    ++ lib.optionals stdenv.isDarwin [ CoreServices ];
 
   meta = with lib; {
-    description = "mdBook preprocessor to render PlantUML diagrams to png images in the book output directory.";
+    description =
+      "mdBook preprocessor to render PlantUML diagrams to png images in the book output directory.";
     homepage = "https://github.com/sytsereitsma/mdbook-plantuml";
     license = [ licenses.mit ];
     maintainers = with maintainers; [ jcouyang ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3af0593686fd..bb686df83b50 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6956,7 +6956,9 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
 
-  mdbook-plantuml = callPackage ../tools/text/mdbook-plantuml { };
+  mdbook-plantuml = callPackage ../tools/text/mdbook-plantuml {
+    inherit (darwin.apple_sdk.frameworks) CoreServices;
+  };
 
   mdcat = callPackage ../tools/text/mdcat {
     inherit (darwin.apple_sdk.frameworks) Security;
