From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] linux: set X86_AMD_PSTATE=y instead of =m
Date: Sat, 03 Dec 2022 08:21:22 +0000
Message-ID: <204246.patch.d3790f6d6805@nixpkgs.nixlore.dev>
In-Reply-To: <204246@nixpkgs.nixlore.dev>
References: <204246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204246/commits/d3790f6d6805a87cd144a784430d1d7cf08e03b6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b9a4991020b229e700fd8d7443f10befdc4dd9ce)
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 6dc9bc6b0f47..22b71ad7af6f 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -78,7 +78,7 @@ let
       INTEL_RAPL                       = whenAtLeast "5.3" module;
       X86_INTEL_LPSS                   = yes;
       X86_INTEL_PSTATE                 = yes;
-      X86_AMD_PSTATE                   = whenAtLeast "5.17" module;
+      X86_AMD_PSTATE                   = whenAtLeast "5.17" yes;
     };
 
     external-firmware = {
