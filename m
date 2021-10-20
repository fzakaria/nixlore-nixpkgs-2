From: "Tom Wieczorek" <t.wieczorek@yieldlab.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kubecfg: add version to ldflags
Date: Wed, 20 Oct 2021 08:42:24 +0000
Message-ID: <142320.patch.b862ed91078c@nixpkgs.nixlore.dev>
In-Reply-To: <142320@nixpkgs.nixlore.dev>
References: <142320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142320/commits/b862ed91078c37cd6ac5fcaa72a401f02113f754
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that the version subcommand will list the actual version, instead of
just "(dev build)".
---
 pkgs/applications/networking/cluster/kubecfg/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/cluster/kubecfg/default.nix b/pkgs/applications/networking/cluster/kubecfg/default.nix
index 61e291340568..7c986bfcbd5b 100644
--- a/pkgs/applications/networking/cluster/kubecfg/default.nix
+++ b/pkgs/applications/networking/cluster/kubecfg/default.nix
@@ -15,6 +15,8 @@ buildGoPackage {
 
   goPackagePath = "github.com/bitnami/kubecfg";
 
+  ldflags = [ "-X main.version=v${version}" ];
+
   meta = {
     description = "A tool for managing Kubernetes resources as code";
     homepage = "https://github.com/bitnami/kubecfg";
