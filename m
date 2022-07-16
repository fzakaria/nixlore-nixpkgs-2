From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] linuxKernels.kernels.linux_xanmod: import helpers
Date: Sat, 16 Jul 2022 22:28:20 +0000
Message-ID: <181771.patch.c6f8eb8c5a8f@nixpkgs.nixlore.dev>
In-Reply-To: <181771@nixpkgs.nixlore.dev>
References: <181771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181771/commits/c6f8eb8c5a8fba0e86533f73776025b57fc091cc
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: fortune <lythe1107@gmail.com>
(cherry picked from commit d688ec7d80bb790e6c0199a8fc0487140fc91319)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 4a2af2450cc3..a0bf4b84e074 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -14,6 +14,7 @@ let
   };
 
   xanmodKernelFor = { version, suffix, hash }: buildLinux (args // rec {
+  with (lib.kernel.whenHelpers version);
     inherit version;
     modDirVersion = "${version}-${suffix}";
 
