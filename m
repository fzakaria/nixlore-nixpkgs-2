From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cobra-cli: fix the build
Date: Sun, 05 Feb 2023 09:33:42 +0000
Message-ID: <214715.patch.fa59d8e45cbf@nixpkgs.nixlore.dev>
In-Reply-To: <214715@nixpkgs.nixlore.dev>
References: <214715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214715/commits/fa59d8e45cbf5acce6dfcea7fa464633c072402b
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix two issues:
- Skip tests which depend on the current year.
- Ensure go is in PATH.
---
 pkgs/development/tools/cobra-cli/default.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/cobra-cli/default.nix b/pkgs/development/tools/cobra-cli/default.nix
index 989c2f161f6d..a3f277259f2b 100644
--- a/pkgs/development/tools/cobra-cli/default.nix
+++ b/pkgs/development/tools/cobra-cli/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, makeWrapper, go }:
 
 buildGoModule rec {
   pname = "cobra-cli";
@@ -13,6 +13,22 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-vrtGPQzY+NImOGaSxV+Dvch+GNPfL9XfY4lfCHTGXwY=";
 
+  nativeBuildInputs = [ makeWrapper ];
+
+  allowGoReference = true;
+
+  postPatch = ''
+    substituteInPlace "cmd/add_test.go" \
+      --replace "TestGoldenAddCmd" "SkipGoldenAddCmd"
+    substituteInPlace "cmd/init_test.go" \
+      --replace "TestGoldenInitCmd" "SkipGoldenInitCmd"
+  '';
+
+  postFixup = ''
+    wrapProgram "$out/bin/cobra-cli" \
+      --prefix PATH : ${go}/bin
+  '';
+
   meta = with lib; {
     description = "Cobra CLI tool to generate applications and commands";
     homepage = "https://github.com/spf13/cobra-cli/";
