From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] linux: set X86_AMD_PSTATE=y instead of =m
Date: Sun, 27 Nov 2022 14:13:31 +0000
Message-ID: <203265.patch.0581b0b006d0@nixpkgs.nixlore.dev>
In-Reply-To: <203265@nixpkgs.nixlore.dev>
References: <203265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203265/commits/0581b0b006d00f2c8b5e375a0580d680af9a68bb
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b9a4991020b229e700fd8d7443f10befdc4dd9ce)
---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index ea6a420f787a..8406ad52ecfc 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -78,6 +78,7 @@ let
       INTEL_RAPL                       = whenAtLeast "5.3" module;
       X86_INTEL_LPSS                   = yes;
       X86_INTEL_PSTATE                 = yes;
+      X86_AMD_PSTATE                   = whenAtLeast "5.17" yes;
     };
 
     external-firmware = {
