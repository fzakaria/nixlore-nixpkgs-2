From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] linuxKernels.kernels.linux_xanmod: adjust config for 5.18
Date: Sat, 16 Jul 2022 22:28:19 +0000
Message-ID: <181771.patch.772158e43a0e@nixpkgs.nixlore.dev>
In-Reply-To: <181771@nixpkgs.nixlore.dev>
References: <181771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181771/commits/772158e43a0e871576a3ca3b0c66864d915dfa30
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ecaaba491d483025370857690266c953e2977941)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index abf2f765b186..4a2af2450cc3 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -34,7 +34,7 @@ let
       X86_AMD_PSTATE = yes;
 
       # Linux RNG framework
-      LRNG = yes;
+      LRNG = whenOlder "5.18" yes;
 
       # Paragon's NTFS3 driver
       NTFS3_FS = module;
