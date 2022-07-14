From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/gitlab: Use squashPaths instead of useNixStoreImage
Date: Thu, 14 Jul 2022 22:51:52 +0000
Message-ID: <181537.patch.b5895fcd0652@nixpkgs.nixlore.dev>
In-Reply-To: <181537@nixpkgs.nixlore.dev>
References: <181537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181537/commits/b5895fcd0652b66901d061a3a9cc98548fa334f0
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This degrades performance compared to the prebuilt ext4 image,
but does not require image rebuilds that are also expensive in both
time and space.
---
 nixos/tests/gitlab.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/gitlab.nix b/nixos/tests/gitlab.nix
index 4f7d3f07f065..1f8e5f00c858 100644
--- a/nixos/tests/gitlab.nix
+++ b/nixos/tests/gitlab.nix
@@ -32,12 +32,13 @@ in {
   };
 
   nodes = {
-    gitlab = { ... }: {
+    gitlab = { config, ... }: {
       imports = [ common/user-account.nix ];
 
       virtualisation.memorySize = if pkgs.stdenv.is64bit then 4096 else 2047;
       virtualisation.cores = 4;
-      virtualisation.useNixStoreImage = true;
+      virtualisation.squashPaths = builtins.attrValues config.services.gitlab.packages;
+
       systemd.services.gitlab.serviceConfig.Restart = mkForce "no";
       systemd.services.gitlab-workhorse.serviceConfig.Restart = mkForce "no";
       systemd.services.gitaly.serviceConfig.Restart = mkForce "no";
