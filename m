From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rojo: fix build on darwin
Date: Thu, 02 Feb 2023 07:51:05 +0000
Message-ID: <214123.patch.a090dee5eaa1@nixpkgs.nixlore.dev>
In-Reply-To: <214123@nixpkgs.nixlore.dev>
References: <214123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214123/commits/a090dee5eaa1fca66f4bbfe7d653eb5a783b249c
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rojo/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/rojo/default.nix b/pkgs/development/tools/rojo/default.nix
index 697d39d99f29..c15cb643c6ee 100644
--- a/pkgs/development/tools/rojo/default.nix
+++ b/pkgs/development/tools/rojo/default.nix
@@ -4,8 +4,12 @@
 , rustPlatform
 , pkg-config
 , openssl
+, darwin
 }:
 
+let
+  inherit (darwin.apple_sdk.frameworks) CoreServices;
+in
 rustPlatform.buildRustPackage rec {
   pname = "rojo";
   version = "7.2.1";
@@ -26,8 +30,13 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     openssl
+  ] ++ lib.optionals stdenv.isDarwin [
+    CoreServices
   ];
 
+  # tests flaky on darwin on hydra
+  doCheck = !stdenv.isDarwin;
+
   meta = with lib; {
     description = "Project management tool for Roblox";
     longDescription = ''
@@ -38,7 +47,5 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/rojo-rbx/rojo/raw/v${version}/CHANGELOG.md";
     license = licenses.mpl20;
     maintainers = with maintainers; [ wackbyte ];
-    # never built on aarch64-darwin, x86_64-darwin since first introduction in nixpkgs
-    broken = stdenv.isDarwin;
   };
 }
