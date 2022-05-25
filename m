From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] linuxPackages.virtualbox: mark broken on Linux 5.18
Date: Wed, 25 May 2022 12:34:34 +0000
Message-ID: <174500.patch.70c1c3046b22@nixpkgs.nixlore.dev>
In-Reply-To: <174500@nixpkgs.nixlore.dev>
References: <174500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174500/commits/70c1c3046b223e7aeeb397bf2633e8ce22c77c14
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 11ab41731c0d2f5c24947b1bc85661f6c8e36f6e)
---
 pkgs/os-specific/linux/virtualbox/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/virtualbox/default.nix b/pkgs/os-specific/linux/virtualbox/default.nix
index 3aae58933c8f..47d7aa4a4dc6 100644
--- a/pkgs/os-specific/linux/virtualbox/default.nix
+++ b/pkgs/os-specific/linux/virtualbox/default.nix
@@ -19,5 +19,6 @@ stdenv.mkDerivation {
 
   meta = virtualbox.meta // {
     description = virtualbox.meta.description + " (kernel modules)";
+    broken = kernel.kernelAtLeast "5.18";
   };
 }
