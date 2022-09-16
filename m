From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightningcss: Add passthru testVersion
Date: Fri, 16 Sep 2022 07:26:23 +0000
Message-ID: <191453.patch.7728c740fa76@nixpkgs.nixlore.dev>
In-Reply-To: <191453@nixpkgs.nixlore.dev>
References: <191453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191453/commits/7728c740fa76e75d03cf5a5e7003b206320e285c
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a version flag now added, Nix expression adds `testVersion`. It
would be better to get the actual version number, but currently the Rust
CLI version is labeled as `alpha` and not in sync with the release
version.
---
 pkgs/development/tools/lightningcss/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/tools/lightningcss/default.nix b/pkgs/development/tools/lightningcss/default.nix
index d9cdfe21ad74..06929d90e8d0 100644
--- a/pkgs/development/tools/lightningcss/default.nix
+++ b/pkgs/development/tools/lightningcss/default.nix
@@ -2,6 +2,8 @@
 , rustPlatform
 , fetchFromGitHub
 , stdenv
+, testers
+, lightningcss
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -23,6 +25,13 @@ rustPlatform.buildRustPackage rec {
 
   cargoTestFlags = [ "--lib" ];
 
+  passthru.tests = {
+    version = testers.testVersion {
+      package = lightningcss;
+      command = "lightningcss --version";
+    };
+  };
+
   meta = with lib; {
     description = "Extremely fast CSS parser, transformer, and minifier written in Rust";
     homepage = "https://lightningcss.dev/";
