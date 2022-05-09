From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] os-specific/linux/vmm_clock: mark kernels older than 4.19 as broken
Date: Mon, 09 May 2022 12:41:54 +0000
Message-ID: <172183.patch.c54682539bf6@nixpkgs.nixlore.dev>
In-Reply-To: <172183@nixpkgs.nixlore.dev>
References: <172183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172183/commits/c54682539bf67ffe4c2bc299d2fb451a335ed70c
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream mentions[1] the oldest tested kernel is 4.19, so mark anything
older as broken.

ZHF: #172160

[1] https://github.com/voutilad/vmm_clock#tested-platforms-and-configs
---
 pkgs/os-specific/linux/vmm_clock/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/vmm_clock/default.nix b/pkgs/os-specific/linux/vmm_clock/default.nix
index a9cc266f6c53..b630ed4749fa 100644
--- a/pkgs/os-specific/linux/vmm_clock/default.nix
+++ b/pkgs/os-specific/linux/vmm_clock/default.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
+    broken = kernel.kernelOlder "4.19";
     description =
       "Experimental implementation of a kvmclock-derived clocksource for Linux guests under OpenBSD's hypervisor";
     homepage = "https://github.com/voutilad/vmm_clock";
