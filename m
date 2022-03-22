From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] linuxPackages.openafs: mark broken on Linux 5.17
Date: Tue, 22 Mar 2022 19:57:29 +0000
Message-ID: <165320.patch.6950ff3756c8@nixpkgs.nixlore.dev>
In-Reply-To: <165320@nixpkgs.nixlore.dev>
References: <165320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165320/commits/6950ff3756c85e940791132fb9fb3d2c88de0a96
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3a06e285c9ec97a32c8f3fc93cc6dfe0c902f8ed)
---
 pkgs/servers/openafs/1.8/module.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/openafs/1.8/module.nix b/pkgs/servers/openafs/1.8/module.nix
index f8b2d222af17..aac99fbc88ee 100644
--- a/pkgs/servers/openafs/1.8/module.nix
+++ b/pkgs/servers/openafs/1.8/module.nix
@@ -69,6 +69,6 @@ stdenv.mkDerivation {
     license = licenses.ipl10;
     platforms = platforms.linux;
     maintainers = with maintainers; [ maggesi spacefrogg ];
-    broken = versionOlder kernel.version "3.18" || kernel.isHardened;
+    broken = kernel.kernelOlder "3.18" || kernel.kernelAtLeast "5.17" || kernel.isHardened;
   };
 }
