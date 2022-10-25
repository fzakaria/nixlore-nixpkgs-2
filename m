From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] soupault: add version test
Date: Tue, 25 Oct 2022 06:21:42 +0000
Message-ID: <197671.patch.a79288063bf9@nixpkgs.nixlore.dev>
In-Reply-To: <197671@nixpkgs.nixlore.dev>
References: <197671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197671/commits/a79288063bf9afdd8661a5435224e888f22d068b
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/soupault/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/typesetting/soupault/default.nix b/pkgs/tools/typesetting/soupault/default.nix
index 8607d73d62b5..bad0313a3727 100644
--- a/pkgs/tools/typesetting/soupault/default.nix
+++ b/pkgs/tools/typesetting/soupault/default.nix
@@ -1,6 +1,8 @@
 { lib
 , fetchFromGitea
 , ocamlPackages
+, soupault
+, testers
 }:
 
 ocamlPackages.buildDunePackage rec {
@@ -37,6 +39,11 @@ ocamlPackages.buildDunePackage rec {
     yaml
   ];
 
+  passthru.tests.version = testers.testVersion {
+    package = soupault;
+    command = "soupault --version-number";
+  };
+
   meta = {
     description = "A tool that helps you create and manage static websites";
     homepage = "https://soupault.app/";
