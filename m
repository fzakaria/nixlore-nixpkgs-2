From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terraform: remove `remove plugins` from postInstall
Date: Fri, 31 Mar 2023 01:57:44 +0000
Message-ID: <224005.patch.f50c28e5e75e@nixpkgs.nixlore.dev>
In-Reply-To: <224005@nixpkgs.nixlore.dev>
References: <224005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224005/commits/f50c28e5e75e9e0aa48ab968ca3b69eff593ddb7
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hasn't been needed for a long time

also remove unneeded fetchpatch
---
 .../applications/networking/cluster/terraform/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index 02717bd99974..0182a4ce50de 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -8,7 +8,6 @@
 , runtimeShell
 , writeText
 , terraform-providers
-, fetchpatch
 , installShellFiles
 }:
 
@@ -38,13 +37,6 @@ let
       nativeBuildInputs = [ installShellFiles ];
 
       postInstall = ''
-        # remove all plugins, they are part of the main binary now
-        for i in $out/bin/*; do
-          if [[ $(basename $i) != terraform ]]; then
-            rm "$i"
-          fi
-        done
-
         # https://github.com/posener/complete/blob/9a4745ac49b29530e07dc2581745a218b646b7a3/cmd/install/bash.go#L8
         installShellCompletion --bash --name terraform <(echo complete -C terraform terraform)
       '';
