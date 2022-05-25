From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] linuxPackages.kvmfr: mark broken on Linux 5.18
Date: Wed, 25 May 2022 12:34:28 +0000
Message-ID: <174500.patch.7c7c1e53536a@nixpkgs.nixlore.dev>
In-Reply-To: <174500@nixpkgs.nixlore.dev>
References: <174500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174500/commits/7c7c1e53536aee8d0f9cff3b10ad152370ab5754
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4f8a58791b1ed3214fe78481a27adad65d441011)
---
 pkgs/os-specific/linux/kvmfr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kvmfr/default.nix b/pkgs/os-specific/linux/kvmfr/default.nix
index ed9c58d26266..4bb20a9b62ae 100644
--- a/pkgs/os-specific/linux/kvmfr/default.nix
+++ b/pkgs/os-specific/linux/kvmfr/default.nix
@@ -35,6 +35,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ j-brn ];
     platforms = [ "x86_64-linux" ];
-    broken = kernel.kernelOlder "5.3";
+    broken = kernel.kernelOlder "5.3" && kernel.kernelAtLeast "5.18";
   };
 }
