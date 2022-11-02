From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/50] fn-cli: fix build on aarch64-darwin
Date: Wed, 02 Nov 2022 22:48:46 +0000
Message-ID: <199243.patch.f73fd03269ce@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243/commits/f73fd03269ce6ec642cb6b25504761b3c55ba083
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/fn-cli/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/fn-cli/default.nix b/pkgs/applications/networking/cluster/fn-cli/default.nix
index c9895fccc9b7..b3c634c3733a 100644
--- a/pkgs/applications/networking/cluster/fn-cli/default.nix
+++ b/pkgs/applications/networking/cluster/fn-cli/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, docker }:
+{ lib, buildGoModule, fetchFromGitHub, docker, updateGolangSysHook }:
 
 buildGoModule rec {
   pname = "fn";
@@ -11,10 +11,14 @@ buildGoModule rec {
     sha256 = "sha256-HeyWMzxSga6T2/BRVwrmgb3utjnVTJk3zhhcVfq8/Cc=";
   };
 
-  vendorSha256 = null;
+  deleteVendor = true;
+
+  vendorSha256 = "sha256-p68t5uHZZUX21v3h71Es+8MsqyZwrfMQtFZUdIoiJto=";
 
   subPackages = ["."];
 
+  nativeBuildInputs = [ updateGolangSysHook ];
+
   buildInputs = [
     docker
   ];
