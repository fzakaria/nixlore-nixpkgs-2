From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] linuxPackages.dddvb: mark broken on Linux 5.18
Date: Wed, 25 May 2022 12:34:22 +0000
Message-ID: <174500.patch.6f6b3fe1a805@nixpkgs.nixlore.dev>
In-Reply-To: <174500@nixpkgs.nixlore.dev>
References: <174500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174500/commits/6f6b3fe1a805503f55c5f75e6302da00e14405a0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2e82459fdc56b67e639019964b17d3be1e7c6ee3)
---
 pkgs/os-specific/linux/dddvb/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/dddvb/default.nix b/pkgs/os-specific/linux/dddvb/default.nix
index 7db444bff0f4..a69947227562 100644
--- a/pkgs/os-specific/linux/dddvb/default.nix
+++ b/pkgs/os-specific/linux/dddvb/default.nix
@@ -35,5 +35,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ hexa ];
     platforms = platforms.linux;
+    broken = kernel.kernelAtLeast "5.18";
   };
 }
