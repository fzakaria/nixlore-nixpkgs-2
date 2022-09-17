From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightningcss: Add passthru testVersion
Date: Sat, 17 Sep 2022 07:35:50 +0000
Message-ID: <191453.c1250021393@nixpkgs.nixlore.dev>
In-Reply-To: <191453@nixpkgs.nixlore.dev>
References: <191453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191453#issuecomment-1250021393
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny sorry, I pushed to my personal fork and not the Microsoft GitHub fork associated with my account. It should be updated now.

```diff
 pkgs/development/tools/lightningcss/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/tools/lightningcss/default.nix b/pkgs/development/tools/lightningcss/default.nix
index 5c553284b77..81bc32dfa79 100644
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
```
