From: "Tom Wieczorek" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubecfg: add -s and -w to ldflags
Date: Wed, 20 Oct 2021 08:42:25 +0000
Message-ID: <142320.patch.12ec5a1f4eb8@nixpkgs.nixlore.dev>
In-Reply-To: <142320@nixpkgs.nixlore.dev>
References: <142320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142320/commits/12ec5a1f4eb8cb5f526f1ec5be181e752c0d85a8
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This turns of debug symbols and the symbol table.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/networking/cluster/kubecfg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kubecfg/default.nix b/pkgs/applications/networking/cluster/kubecfg/default.nix
index 7c986bfcbd5b..c46c6ed26301 100644
--- a/pkgs/applications/networking/cluster/kubecfg/default.nix
+++ b/pkgs/applications/networking/cluster/kubecfg/default.nix
@@ -15,7 +15,7 @@ buildGoPackage {
 
   goPackagePath = "github.com/bitnami/kubecfg";
 
-  ldflags = [ "-X main.version=v${version}" ];
+  ldflags = [ "-s" "-w" "-X main.version=v${version}" ];
 
   meta = {
     description = "A tool for managing Kubernetes resources as code";
