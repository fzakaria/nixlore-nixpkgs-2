From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openafs_1_8: disable for hardened kernels
Date: Sun, 01 Nov 2020 22:37:21 +0000
Message-ID: <102399.patch.efd853f0812a@nixpkgs.nixlore.dev>
In-Reply-To: <102399@nixpkgs.nixlore.dev>
References: <102399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102399/commits/efd853f0812a7644653a13622151b1985615e522
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/openafs/1.8/module.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/openafs/1.8/module.nix b/pkgs/servers/openafs/1.8/module.nix
index e5a475e4625e..7b7a69fcf8ba 100644
--- a/pkgs/servers/openafs/1.8/module.nix
+++ b/pkgs/servers/openafs/1.8/module.nix
@@ -56,7 +56,7 @@ in stdenv.mkDerivation {
     license = licenses.ipl10;
     platforms = platforms.linux;
     maintainers = [ maintainers.maggesi maintainers.spacefrogg ];
-    broken = with kernel; kernelOlder "3.18" || kernelAtLeast "5.8";
+    broken = with kernel; kernelOlder "3.18" || kernelAtLeast "5.8" || isHardened;
   };
 
 }
