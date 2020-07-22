From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kub3d: add shell completions
Date: Wed, 22 Jul 2020 22:24:52 +0000
Message-ID: <93680.patch.7f8171b2b6ee@nixpkgs.nixlore.dev>
In-Reply-To: <93680@nixpkgs.nixlore.dev>
References: <93680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93680/commits/7f8171b2b6eebb934d6bbb6c43ff94d5fc037b40
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/cluster/kube3d/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kube3d/default.nix b/pkgs/applications/networking/cluster/kube3d/default.nix
index cf60bd65ecdc..fa4d9e2a2689 100644
--- a/pkgs/applications/networking/cluster/kube3d/default.nix
+++ b/pkgs/applications/networking/cluster/kube3d/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildGoModule, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub, installShellFiles }:
 
 buildGoModule rec {
   pname = "kube3d";
@@ -22,6 +22,14 @@ buildGoModule rec {
       -X github.com/rancher/k3d/v3/version.K3sVersion=v${k3sVersion}
   '';
 
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = ''
+   for shell in bash zsh; do
+     $out/bin/k3d completion $shell > k3d.$shell
+     installShellCompletion k3d.$shell
+   done
+  '';
+
   vendorSha256 = null;
 
   meta = with stdenv.lib; {
