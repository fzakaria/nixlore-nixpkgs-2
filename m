From: "Tom Wieczorek" <t.wieczorek@yieldlab.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] kubecfg: install shell completions
Date: Thu, 21 Oct 2021 06:50:29 +0000
Message-ID: <142449.patch.4d1497161559@nixpkgs.nixlore.dev>
In-Reply-To: <142449@nixpkgs.nixlore.dev>
References: <142449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142449/commits/4d1497161559a26d5e371ff5795aea12ea2b9d6d
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the completions for bash and zsh to postInstall.
---
 .../networking/cluster/kubecfg/default.nix             | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kubecfg/default.nix b/pkgs/applications/networking/cluster/kubecfg/default.nix
index c46c6ed26301..936ec94bd096 100644
--- a/pkgs/applications/networking/cluster/kubecfg/default.nix
+++ b/pkgs/applications/networking/cluster/kubecfg/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoPackage, fetchFromGitHub, ... }:
+{ lib, buildGoPackage, fetchFromGitHub, installShellFiles, ... }:
 
 let version = "0.21.0"; in
 
@@ -17,6 +17,14 @@ buildGoPackage {
 
   ldflags = [ "-s" "-w" "-X main.version=v${version}" ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --cmd kubecfg \
+      --bash <($out/bin/kubecfg completion --shell=bash) \
+      --zsh  <($out/bin/kubecfg completion --shell=zsh)
+  '';
+
   meta = {
     description = "A tool for managing Kubernetes resources as code";
     homepage = "https://github.com/bitnami/kubecfg";
