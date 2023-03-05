From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/firewall: assert that the kernel supports conntrack helper auto-loading
Date: Sun, 05 Mar 2023 08:26:32 +0000
Message-ID: <219653.patch.dc4b8f56a5e9@nixpkgs.nixlore.dev>
In-Reply-To: <219653@nixpkgs.nixlore.dev>
References: <219653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219653/commits/dc4b8f56a5e9da4a2faf0f6a1f99419b9af8dcdf
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 18f85de76dac7d3a86767be3aea313a1add5ec67)
---
 nixos/modules/services/networking/firewall.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index 27119dcc57c5..01746fe78708 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -551,6 +551,11 @@ in
       # values.
       { assertion = cfg.checkReversePath == false || kernelHasRPFilter;
         message = "This kernel does not support rpfilter"; }
+
+      {
+        assertion = cfg.autoLoadConntrackHelpers -> lib.versionOlder config.boot.kernelPackages.kernel.version "6";
+        message = "conntrack helper autoloading has been removed from kernel 6.0 and newer";
+      }
     ];
 
     systemd.services.firewall = {
