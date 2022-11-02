From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/50] gst: fix build on aarch64-darwin
Date: Wed, 02 Nov 2022 22:48:37 +0000
Message-ID: <199243.patch.1789141b8966@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243/commits/1789141b896630e9c2235b73399ff3126adb21bf
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/gst/default.nix          | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/gst/default.nix b/pkgs/applications/version-management/git-and-tools/gst/default.nix
index f0f347d14ca4..38d8b319c4fe 100644
--- a/pkgs/applications/version-management/git-and-tools/gst/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/gst/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , git
 , ghq
+, updateGolangSysHook
 }:
 
 buildGoModule rec {
@@ -16,13 +17,14 @@ buildGoModule rec {
     sha256 = "07cixz5wlzzb4cwcrncg2mz502wlhd3awql5js1glw9f6qfwc5in";
   };
 
-  vendorSha256 = "0k5xl55vzpl64gwsgaff92jismpx6y7l2ia0kx7gamd1vklf0qwh";
+  vendorSha256 = "sha256-oYtosCZwZAAxUipSC/ftngdT9QdgUT/EyssTCerKAmc=";
 
   doCheck = false;
 
   nativeBuildInputs = [
     git
     ghq
+    updateGolangSysHook
   ];
 
   ldflags = [
