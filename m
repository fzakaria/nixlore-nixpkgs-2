From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: enable ikheaders as optional module
Date: Mon, 07 Jun 2021 09:26:16 +0000
Message-ID: <126052.patch.b95ebdd0ff4a@nixpkgs.nixlore.dev>
In-Reply-To: <126052@nixpkgs.nixlore.dev>
References: <126052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126052/commits/b95ebdd0ff4a8083757626d43b65f76f62d3bebb
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module provides kernel headers in procfs at runtime, when loaded.
Enabling this option has no runtime overhead if not used and a small
memory overhead if loaded.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 776a422df735..e5b3a2c9c3f9 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -845,6 +845,7 @@ let
 
       X86_AMD_PLATFORM_DEVICE = yes;
 
+      IKHEADERS = whenAtLeast "5.2" module; # kernel headers, required to build eBPF tracing program
     } // optionalAttrs (stdenv.hostPlatform.system == "x86_64-linux" || stdenv.hostPlatform.system == "aarch64-linux") {
       # Enable CPU/memory hotplug support
       # Allows you to dynamically add & remove CPUs/memory to a VM client running NixOS without requiring a reboot
