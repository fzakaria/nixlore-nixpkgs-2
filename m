From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] linuxPackages.openafs: mark broken on Linux 5.18
Date: Mon, 23 May 2022 12:08:15 +0000
Message-ID: <174103.patch.d7446ec4678e@nixpkgs.nixlore.dev>
In-Reply-To: <174103@nixpkgs.nixlore.dev>
References: <174103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174103/commits/d7446ec4678e97e7f80023d1e6a788d3c4894a2b
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/openafs/1.8/module.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/openafs/1.8/module.nix b/pkgs/servers/openafs/1.8/module.nix
index c8be2eec27a8..6e738d025ea0 100644
--- a/pkgs/servers/openafs/1.8/module.nix
+++ b/pkgs/servers/openafs/1.8/module.nix
@@ -103,6 +103,6 @@ stdenv.mkDerivation {
     license = licenses.ipl10;
     platforms = platforms.linux;
     maintainers = with maintainers; [ maggesi spacefrogg ];
-    broken = kernel.isHardened;
+    broken = kernel.isHardened || kernel.kernelAtLeast "5.18";
   };
 }
