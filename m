From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] linuxPackages.bbswitch: mark broken on Linux 5.18
Date: Mon, 23 May 2022 12:08:00 +0000
Message-ID: <174103.patch.48d76730a3c0@nixpkgs.nixlore.dev>
In-Reply-To: <174103@nixpkgs.nixlore.dev>
References: <174103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174103/commits/48d76730a3c0f570e05559ba118a565fa3b1e7a0
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/bbswitch/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/bbswitch/default.nix b/pkgs/os-specific/linux/bbswitch/default.nix
index 4d081225f11e..4f19c29e1c38 100644
--- a/pkgs/os-specific/linux/bbswitch/default.nix
+++ b/pkgs/os-specific/linux/bbswitch/default.nix
@@ -64,5 +64,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/Bumblebee-Project/bbswitch";
     maintainers = with maintainers; [ abbradar ];
     license = licenses.gpl2Plus;
+    broken = kernel.kernelAtLeast "5.18";
   };
 }
