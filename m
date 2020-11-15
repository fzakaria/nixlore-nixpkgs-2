From: "Vincent Desjardins" <vdesjardins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] velero: rename completion file names
Date: Sun, 15 Nov 2020 21:21:10 +0000
Message-ID: <103935.patch.86e6e8164a46@nixpkgs.nixlore.dev>
In-Reply-To: <103935@nixpkgs.nixlore.dev>
References: <103935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103935/commits/86e6e8164a466b35157170ed41ed55d848c526ee
X-GitHub-Login: vdesjardins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevent collision with Helm package.
---
 pkgs/applications/networking/cluster/velero/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/velero/default.nix b/pkgs/applications/networking/cluster/velero/default.nix
index 0d5835a8cde1..1cc72cb62bc5 100644
--- a/pkgs/applications/networking/cluster/velero/default.nix
+++ b/pkgs/applications/networking/cluster/velero/default.nix
@@ -27,9 +27,9 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
   postInstall = ''
-    $out/bin/velero completion bash > helm.bash
-    $out/bin/velero completion zsh > helm.zsh
-    installShellCompletion helm.{bash,zsh}
+    $out/bin/velero completion bash > velero.bash
+    $out/bin/velero completion zsh > velero.zsh
+    installShellCompletion velero.{bash,zsh}
   '';
 
   meta = with stdenv.lib; {
