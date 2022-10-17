From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <stan.pitucha@envato.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rojo: fix darwin build
Date: Mon, 17 Oct 2022 13:42:05 +0000
Message-ID: <196425.patch.baf90a8999e0@nixpkgs.nixlore.dev>
In-Reply-To: <196425@nixpkgs.nixlore.dev>
References: <196425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196425/commits/baf90a8999e03325d669df3919e605be6749c928
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rojo/default.nix | 3 +++
 pkgs/top-level/all-packages.nix         | 4 +++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rojo/default.nix b/pkgs/development/tools/rojo/default.nix
index 3a2645e788ef..69ff0e360016 100644
--- a/pkgs/development/tools/rojo/default.nix
+++ b/pkgs/development/tools/rojo/default.nix
@@ -4,6 +4,7 @@
 , rustPlatform
 , pkg-config
 , openssl
+, CoreServices
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -26,6 +27,8 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     openssl
+  ] ++ lib.optionals stdenv.isDarwin [
+    CoreServices
   ];
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac51b9fcc46b..0453a75956f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25367,7 +25367,9 @@ with pkgs;
 
   roccat-tools = callPackage ../os-specific/linux/roccat-tools { };
 
-  rojo = callPackage ../development/tools/rojo { };
+  rojo = callPackage ../development/tools/rojo {
+    inherit (darwin.apple_sdk.frameworks) CoreServices;
+  };
 
   rtsp-simple-server = callPackage ../servers/rtsp-simple-server { };
 
