From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] linuxPackages.nvidiabl: mark broken on Linux 5.18
Date: Wed, 25 May 2022 12:34:30 +0000
Message-ID: <174500.patch.980cd4fb747f@nixpkgs.nixlore.dev>
In-Reply-To: <174500@nixpkgs.nixlore.dev>
References: <174500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174500/commits/980cd4fb747f16e5f25bcba4bea6b7df921c6d7a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c49453790213fa0851ba3179b81f11253d26ca0b)
---
 pkgs/os-specific/linux/nvidiabl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/nvidiabl/default.nix b/pkgs/os-specific/linux/nvidiabl/default.nix
index 3e6b47ccef2e..0f4d485a4edc 100644
--- a/pkgs/os-specific/linux/nvidiabl/default.nix
+++ b/pkgs/os-specific/linux/nvidiabl/default.nix
@@ -32,5 +32,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2;
     platforms = [ "x86_64-linux" "i686-linux" ];
     maintainers = with maintainers; [ yorickvp ];
+    broken = kernel.kernelAtLeast "5.18";
   };
 }
