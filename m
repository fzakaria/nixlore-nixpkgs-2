From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spicedb: add patch for CVE-2023-29193
Date: Sun, 07 May 2023 12:44:28 +0000
Message-ID: <230515.patch.b9552d9db278@nixpkgs.nixlore.dev>
In-Reply-To: <230515@nixpkgs.nixlore.dev>
References: <230515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230515/commits/b9552d9db2784a676a8c2ab2ca149b90c72886e1
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/spicedb/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/spicedb/default.nix b/pkgs/servers/spicedb/default.nix
index a7da457ea38f..379d3c52bc5a 100644
--- a/pkgs/servers/spicedb/default.nix
+++ b/pkgs/servers/spicedb/default.nix
@@ -2,6 +2,7 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
+, fetchpatch
 }:
 
 buildGoModule rec {
@@ -17,6 +18,14 @@ buildGoModule rec {
 
   vendorHash = "sha256-lO4H2DlMfYuV2BYPnMV3Ynx0khFE6KDxf/aXA53pBpU";
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2023-29193.patch";
+      url = "https://github.com/authzed/spicedb/commit/9bbd7d76b6eaba33fe0236014f9b175d21232999.patch";
+      sha256 = "sha256-4tldtTg5LUDmTPxIgZYEX7JMCx6Dxu99UaEnQwWTrnw=";
+    })
+  ];
+
   subPackages = [ "cmd/spicedb" ];
 
   meta = with lib; {
