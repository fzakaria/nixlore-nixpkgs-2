From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/50] mynewt-newtmgr: fix build on aarch64-darwin
Date: Wed, 02 Nov 2022 22:48:59 +0000
Message-ID: <199243.patch.595888be632e@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243/commits/595888be632e60bf05ddf51dff6c03991bec471d
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mynewt-newtmgr/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/mynewt-newtmgr/default.nix b/pkgs/tools/misc/mynewt-newtmgr/default.nix
index 987b17caa1b6..4d231a60d69d 100644
--- a/pkgs/tools/misc/mynewt-newtmgr/default.nix
+++ b/pkgs/tools/misc/mynewt-newtmgr/default.nix
@@ -4,6 +4,7 @@
 , stdenv
 , testers
 , mynewt-newtmgr
+, updateGolangSysHook
 }:
 
 buildGoModule rec {
@@ -17,7 +18,9 @@ buildGoModule rec {
     sha256 = "sha256-fobaMkYLLK5qclogtClGdOjgTbmuse/72T3APNssYa4=";
   };
 
-  vendorSha256 = "sha256-+vOZoueoMqlGnopLKc6pCgTmcgI34pxaMNbr6Y+JCfQ=";
+  nativeBuildInputs = [ updateGolangSysHook ];
+
+  vendorSha256 = "sha256-oBr+nSHRV1sQQCZ4opMAOlQyK7iszmO15aa8t9U8TXM=";
 
   passthru.tests.version = testers.testVersion {
     package = mynewt-newtmgr;
