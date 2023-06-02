From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] relic: add version test
Date: Fri, 02 Jun 2023 13:27:19 +0000
Message-ID: <235586.patch.05fe7dd890b3@nixpkgs.nixlore.dev>
In-Reply-To: <235586@nixpkgs.nixlore.dev>
References: <235586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235586/commits/05fe7dd890b3f4a6b2646a394923de1da89a6e4a
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/relic/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/relic/default.nix b/pkgs/development/tools/relic/default.nix
index bd10b3717601..8d5d9fb3231e 100644
--- a/pkgs/development/tools/relic/default.nix
+++ b/pkgs/development/tools/relic/default.nix
@@ -1,4 +1,9 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, testers
+, relic
+}:
 
 buildGoModule rec {
   pname = "relic";
@@ -20,6 +25,12 @@ buildGoModule rec {
     "-X=main.commit=${src.rev}"
   ];
 
+  passthru.tests = {
+    version = testers.testVersion {
+      package = relic;
+    };
+  };
+
   meta = with lib; {
     homepage = "https://github.com/sassoftware/relic";
     description = "A service and a tool for adding digital signatures to operating system packages for Linux and Windows";
