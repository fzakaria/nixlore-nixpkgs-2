From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] balena-cli: Fix darwin build
Date: Wed, 30 Aug 2023 07:31:44 +0000
Message-ID: <252281.patch.7afe4e3282a9@nixpkgs.nixlore.dev>
In-Reply-To: <252281@nixpkgs.nixlore.dev>
References: <252281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252281/commits/7afe4e3282a9a5fbce0729ad68843fc0572247b5
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/balena-cli/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/balena-cli/default.nix b/pkgs/tools/admin/balena-cli/default.nix
index c687eb994d943..bb674a83f3221 100644
--- a/pkgs/tools/admin/balena-cli/default.nix
+++ b/pkgs/tools/admin/balena-cli/default.nix
@@ -7,6 +7,7 @@
 , nodePackages
 , python3
 , udev
+, darwin
 }:
 
 buildNpmPackage rec {
@@ -30,10 +31,15 @@ buildNpmPackage rec {
   nativeBuildInputs = [
     nodePackages.node-gyp
     python3
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.cctools
   ];
 
-  buildInputs = lib.optionals (!stdenv.isDarwin) [
+  buildInputs = lib.optionals stdenv.isLinux [
     udev
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Foundation
+    darwin.apple_sdk.frameworks.Cocoa
   ];
 
   passthru.tests.version = testers.testVersion {
