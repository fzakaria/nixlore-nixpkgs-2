From: "Eric Bailey" <e.bailey@sportradar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes-helm: add updateScript
Date: Thu, 20 May 2021 00:27:21 +0000
Message-ID: <123750.patch.cc2f1d5bae49@nixpkgs.nixlore.dev>
In-Reply-To: <123750@nixpkgs.nixlore.dev>
References: <123750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123750/commits/cc2f1d5bae49afc1257506c2491f09ff2996865d
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fix meta.homepage.
---
 .../networking/cluster/helm/default.nix             | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
index 0508830918fd..5ff76e145eee 100644
--- a/pkgs/applications/networking/cluster/helm/default.nix
+++ b/pkgs/applications/networking/cluster/helm/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
+{ lib, buildGoModule, fetchFromGitHub, writeScript, installShellFiles }:
 
 buildGoModule rec {
   pname = "helm";
@@ -24,8 +24,17 @@ buildGoModule rec {
     installShellCompletion helm.{bash,zsh}
   '';
 
+  passthru.updateScript = writeScript "update-helm" ''
+    #! /usr/bin/env nix-shell
+    #! nix-shell -i bash -p common-updater-scripts curl findutils
+    set -eufo pipefail
+    curl -s https://api.github.com/repos/helm/helm/releases/latest |
+        jq -e -r '.tag_name | ltrimstr("v")' |
+        xargs update-source-version kubernetes-helm
+  '';
+
   meta = with lib; {
-    homepage = "https://github.com/kubernetes/helm";
+    inherit (src.meta) homepage;
     description = "A package manager for kubernetes";
     license = licenses.asl20;
     maintainers = with maintainers; [ rlupton20 edude03 saschagrunert Frostman Chili-Man ];
