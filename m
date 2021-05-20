From: "Eric Bailey" <e.bailey@sportradar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] helmfile: add updateScript
Date: Thu, 20 May 2021 00:26:20 +0000
Message-ID: <123749.patch.661e03fc237a@nixpkgs.nixlore.dev>
In-Reply-To: <123749@nixpkgs.nixlore.dev>
References: <123749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123749/commits/661e03fc237aaf87c449a3e39e90b56fc3708b19
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/helmfile/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/helmfile/default.nix b/pkgs/applications/networking/cluster/helmfile/default.nix
index 04d5ab2ed57a..fe1273aea723 100644
--- a/pkgs/applications/networking/cluster/helmfile/default.nix
+++ b/pkgs/applications/networking/cluster/helmfile/default.nix
@@ -27,9 +27,12 @@ buildGoModule rec {
   '';
 
   passthru.updateScript = writeScript "update-helmfile" ''
+    #! /usr/bin/env nix-shell
+    #! nix-shell -i bash -p common-updater-scripts curl findutils
     set -eufo pipefail
-    latestTag=$(curl -s https://api.github.com/repos/${src.owner}/${src.repo}/releases/latest | jq -r '.tag_name | ltrimstr("v")')
-    update-source-version ${pname} "''${latestTag#v}"
+    curl -s https://api.github.com/repos/roboll/${pname}/releases/latest |
+        jq -e -r '.tag_name | ltrimstr("v")' |
+        xargs update-source-version ${pname}
   '';
 
   meta = {
