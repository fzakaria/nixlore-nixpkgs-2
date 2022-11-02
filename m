From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/50] umoci: fix build on aarch64-darwin
Date: Wed, 02 Nov 2022 22:49:13 +0000
Message-ID: <199243.patch.6a30229cdd2f@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243/commits/6a30229cdd2f872a911f1b25fbbab1b273a91efc
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/umoci/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/umoci/default.nix b/pkgs/applications/virtualization/umoci/default.nix
index 99e8ddf34a51..4029e6a6bbf4 100644
--- a/pkgs/applications/virtualization/umoci/default.nix
+++ b/pkgs/applications/virtualization/umoci/default.nix
@@ -4,6 +4,7 @@
 , go-md2man
 , installShellFiles
 , bash
+, updateGolangSysHook
 }:
 
 buildGoModule rec {
@@ -17,13 +18,15 @@ buildGoModule rec {
     sha256 = "0in8kyi4jprvbm3zsl3risbjj8b0ma62yl3rq8rcvcgypx0mn7d4";
   };
 
-  vendorSha256 = null;
+  deleteVendor = true;
+
+  vendorSha256 = "sha256-hgA7ulzxzhxssyNrzhK1RRwZDLI5H0aG4n9Sj+zqItc=";
 
   doCheck = false;
 
   ldflags = [ "-s" "-w" "-X main.version=${version}" ];
 
-  nativeBuildInputs = [ go-md2man installShellFiles ];
+  nativeBuildInputs = [ go-md2man installShellFiles updateGolangSysHook ];
 
   postInstall = ''
     make docs SHELL="$SHELL"
