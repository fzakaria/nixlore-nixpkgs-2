From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/50] webwormhole: fix build on aarch64-darwin
Date: Wed, 02 Nov 2022 22:49:17 +0000
Message-ID: <199243.patch.7e0dcbcd71b6@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243/commits/7e0dcbcd71b654f55a34bf82a58eb9e560aa0137
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/webwormhole/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/webwormhole/default.nix b/pkgs/tools/networking/webwormhole/default.nix
index aed0b624d44a..f3177d2c8600 100644
--- a/pkgs/tools/networking/webwormhole/default.nix
+++ b/pkgs/tools/networking/webwormhole/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, updateGolangSysHook }:
 
 buildGoModule rec {
   pname = "webwormhole";
@@ -11,7 +11,9 @@ buildGoModule rec {
     sha256 = "D10xmBwmEbeR3nU4CmppFBzdeE4Pm2+o/Vb5Yd+pPtM=";
   };
 
-  vendorSha256 = "sha256-yK04gjDO6JSDcJULcbJBBuPBhx792JNn+B227lDUrWk=";
+  nativeBuildInputs = [ updateGolangSysHook ];
+
+  vendorSha256 = "sha256-n1MgsOWeVkPTYhK5HUYvEcvf0rDEjkSd+Yyr7Nkh8hk=";
 
   meta = with lib; {
     description = "Send files using peer authenticated WebRTC";
