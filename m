From: "psondej" <patryk.sondej@grupawp.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kics: add version test
Date: Thu, 10 Nov 2022 03:19:49 +0000
Message-ID: <200468.patch.d4be94cb82a9@nixpkgs.nixlore.dev>
In-Reply-To: <200468@nixpkgs.nixlore.dev>
References: <200468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200468/commits/d4be94cb82a9a722000f656d868bebf3f5877d63
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/kics/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/kics/default.nix b/pkgs/tools/admin/kics/default.nix
index ef3239355f09..8c8000168d5c 100644
--- a/pkgs/tools/admin/kics/default.nix
+++ b/pkgs/tools/admin/kics/default.nix
@@ -1,4 +1,10 @@
-{ stdenv, buildGoModule, fetchFromGitHub, lib }:
+{ stdenv
+, buildGoModule
+, fetchFromGitHub
+, lib
+, testers
+, kics
+}:
 
 buildGoModule rec {
   pname = "kics";
@@ -25,6 +31,11 @@ buildGoModule rec {
     "-X github.com/Checkmarx/kics/internal/constants.Version=${version}"
   ];
 
+  passthru.tests.version = testers.testVersion {
+    package = kics;
+    command = "kics version";
+  };
+
   meta = with lib; {
     description = ''
       Find security vulnerabilities, compliance issues, and infrastructure misconfigurations early in the development
