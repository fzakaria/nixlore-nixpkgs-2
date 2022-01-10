From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.kvmfr: mark broken on Linux 5.16
Date: Mon, 10 Jan 2022 05:02:35 +0000
Message-ID: <154247.patch.69cb2861b7c2@nixpkgs.nixlore.dev>
In-Reply-To: <154247@nixpkgs.nixlore.dev>
References: <154247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154247/commits/69cb2861b7c209150096634514c4cb51607dcf7d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 871b03cc67ef813fc1ff4f6798ddd4e71b6569b9)
---
 pkgs/os-specific/linux/kvmfr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kvmfr/default.nix b/pkgs/os-specific/linux/kvmfr/default.nix
index 6b5f31a1d350..84bdb3a72b27 100644
--- a/pkgs/os-specific/linux/kvmfr/default.nix
+++ b/pkgs/os-specific/linux/kvmfr/default.nix
@@ -28,6 +28,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ j-brn ];
     platforms = [ "x86_64-linux" ];
-    broken = kernel.kernelOlder "5.3";
+    broken = kernel.kernelOlder "5.3" || kernel.kernelAtLeast "5.16";
   };
 }
