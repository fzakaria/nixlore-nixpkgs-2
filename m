From: "CamoCatX" <69330490+CamoCatX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Update hardened.nix
Date: Wed, 09 Aug 2023 02:18:35 +0000
Message-ID: <248060.patch.0cab6d5c176d@nixpkgs.nixlore.dev>
In-Reply-To: <248060@nixpkgs.nixlore.dev>
References: <248060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248060/commits/0cab6d5c176d0c0620f646113d50840d4f6a3f31
X-GitHub-Login: CamoCatX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/hardened.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
index 856ee480fc0b..2b880bd079e5 100644
--- a/nixos/modules/profiles/hardened.nix
+++ b/nixos/modules/profiles/hardened.nix
@@ -19,9 +19,6 @@ with lib;
 
   nix.settings.allowed-users = mkDefault [ "@users" ];
 
-  environment.memoryAllocator.provider = mkDefault "scudo";
-  environment.variables.SCUDO_OPTIONS = mkDefault "ZeroContents=1";
-
   security.lockKernelModules = mkDefault true;
 
   security.protectKernelImage = mkDefault true;
@@ -30,6 +27,8 @@ with lib;
 
   security.forcePageTableIsolation = mkDefault true;
 
+  security.sudo.execWheelOnly = true;
+
   # This is required by podman to run containers in rootless mode.
   security.unprivilegedUsernsClone = mkDefault config.virtualisation.containers.enable;
 
@@ -115,4 +114,10 @@ with lib;
   # Ignore outgoing ICMP redirects (this is ipv4 only)
   boot.kernel.sysctl."net.ipv4.conf.all.send_redirects" = mkDefault false;
   boot.kernel.sysctl."net.ipv4.conf.default.send_redirects" = mkDefault false;
+  
+  # Disabling this so  an attacker cannot gain root access by passing init=/bin/sh as a kernel parameter.
+  boot.loader.systemd-boot.editor = false;
+ 
+  # Coredump gives infomation (sometimes sensitive) during crash, it also slows down the system.
+  systemd.coredump.enable = false; 
 }
