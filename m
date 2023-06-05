From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] berglas: add version test
Date: Mon, 05 Jun 2023 02:31:16 +0000
Message-ID: <235999.patch.c9d6b8a2bac3@nixpkgs.nixlore.dev>
In-Reply-To: <235999@nixpkgs.nixlore.dev>
References: <235999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235999/commits/c9d6b8a2bac3d3d869533a00629e7924c2695b04
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/berglas/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/berglas/default.nix b/pkgs/tools/admin/berglas/default.nix
index 97c7cbacba0f..f9af2e94c015 100644
--- a/pkgs/tools/admin/berglas/default.nix
+++ b/pkgs/tools/admin/berglas/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, testers, berglas }:
 
 let
   skipTests = {
@@ -46,6 +46,12 @@ buildGoModule rec {
 
   postPatch = skipTestsCommand;
 
+  passthru.tests = {
+    version = testers.testVersion {
+      package = berglas;
+    };
+  };
+
   meta = with lib; {
     description = "A tool for managing secrets on Google Cloud";
     homepage = "https://github.com/GoogleCloudPlatform/berglas";
