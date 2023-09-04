From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] goss: add passthru.updateScript, tests.version
Date: Mon, 04 Sep 2023 10:33:46 +0000
Message-ID: <253245.patch.81dad28a5474@nixpkgs.nixlore.dev>
In-Reply-To: <253245@nixpkgs.nixlore.dev>
References: <253245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253245/commits/81dad28a547481d707b3a2bad27cfdbf17d5a8c2
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/goss/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/goss/default.nix b/pkgs/tools/misc/goss/default.nix
index 09c0e4d369371..ef3d60aa07562 100644
--- a/pkgs/tools/misc/goss/default.nix
+++ b/pkgs/tools/misc/goss/default.nix
@@ -1,4 +1,10 @@
-{ lib, fetchFromGitHub, buildGoModule }:
+{ buildGoModule
+, fetchFromGitHub
+, goss
+, nix-update-script
+, lib
+, testers
+}:
 
 buildGoModule rec {
   pname = "goss";
@@ -26,6 +32,15 @@ buildGoModule rec {
     "-skip" "^TestPrometheus"
   ];
 
+  passthru = {
+    tests.version = testers.testVersion {
+      command = "goss --version";
+      package = goss;
+      version = "v${version}";
+    };
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     homepage = "https://github.com/goss-org/goss/";
     changelog = "https://github.com/goss-org/goss/releases/tag/v${version}";
