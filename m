From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.r8168: update broken
Date: Wed, 31 Aug 2022 18:11:45 +0000
Message-ID: <189151.patch.6ed995f76cb4@nixpkgs.nixlore.dev>
In-Reply-To: <189151@nixpkgs.nixlore.dev>
References: <189151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189151/commits/6ed995f76cb4750c780fceade4901abb7dd7d78f
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/r8168/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/r8168/default.nix b/pkgs/os-specific/linux/r8168/default.nix
index bcf5fb8956ab..69e779dfaa66 100644
--- a/pkgs/os-specific/linux/r8168/default.nix
+++ b/pkgs/os-specific/linux/r8168/default.nix
@@ -54,6 +54,6 @@ in stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ timokau ];
-    broken = kernel.kernelAtLeast "5.17";
+    broken = (lib.versions.majorMinor kernel.modDirVersion) != "5.15";
   };
 }
