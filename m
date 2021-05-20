From: "Eric Bailey" <e.bailey@sportradar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wip
Date: Thu, 20 May 2021 00:26:19 +0000
Message-ID: <123749.patch.7066a88655e8@nixpkgs.nixlore.dev>
In-Reply-To: <123749@nixpkgs.nixlore.dev>
References: <123749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123749/commits/7066a88655e8a815bfe840bb352e365b20ad0b79
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/helmfile/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/helmfile/default.nix b/pkgs/applications/networking/cluster/helmfile/default.nix
index 4c6040c028ba..04d5ab2ed57a 100644
--- a/pkgs/applications/networking/cluster/helmfile/default.nix
+++ b/pkgs/applications/networking/cluster/helmfile/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, makeWrapper, kubernetes-helm }:
+{ lib, buildGoModule, fetchFromGitHub, makeWrapper, writeScript, kubernetes-helm }:
 
 buildGoModule rec {
   pname = "helmfile";
@@ -26,6 +26,12 @@ buildGoModule rec {
       --prefix PATH : ${lib.makeBinPath [ kubernetes-helm ]}
   '';
 
+  passthru.updateScript = writeScript "update-helmfile" ''
+    set -eufo pipefail
+    latestTag=$(curl -s https://api.github.com/repos/${src.owner}/${src.repo}/releases/latest | jq -r '.tag_name | ltrimstr("v")')
+    update-source-version ${pname} "''${latestTag#v}"
+  '';
+
   meta = {
     description = "Deploy Kubernetes Helm charts";
     homepage = "https://github.com/roboll/helmfile";
