From: "Mauricio Scheffer" <mauricioscheffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] turbo: add CoreServices for darwin
Date: Tue, 21 Feb 2023 09:23:58 +0000
Message-ID: <217476.patch.02d3d66754a2@nixpkgs.nixlore.dev>
In-Reply-To: <217476@nixpkgs.nixlore.dev>
References: <217476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217476/commits/02d3d66754a2e57a3afde03226910c8d1f2297f0
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/turbo/default.nix | 4 ++++
 pkgs/top-level/all-packages.nix   | 4 +++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/turbo/default.nix b/pkgs/tools/misc/turbo/default.nix
index bba0c40bbf20..ebc7750b7ab0 100644
--- a/pkgs/tools/misc/turbo/default.nix
+++ b/pkgs/tools/misc/turbo/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , fetchFromGitHub
 , buildGoModule
 , git
@@ -12,6 +13,7 @@
 , extra-cmake-modules
 , fontconfig
 , go
+, CoreServices
 }:
 let
   version = "1.8.1";
@@ -37,6 +39,8 @@ let
       protoc-gen-go-grpc
     ];
 
+    buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ];
+
     preBuild = ''
       make compile-protos
     '';
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 930a9c58276d..4a9150d71ea1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12952,7 +12952,9 @@ with pkgs;
 
   tuptime = callPackage ../tools/system/tuptime { };
 
-  turbo = callPackage ../tools/misc/turbo { };
+  turbo = callPackage ../tools/misc/turbo {
+    inherit (darwin.apple_sdk.frameworks) CoreServices;
+  };
 
   turses = callPackage ../applications/networking/instant-messengers/turses { };
 
