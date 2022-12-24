From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/macos-builder: review comments from #206951
Date: Sat, 24 Dec 2022 00:58:36 +0000
Message-ID: <207486.patch.6ed75a168dd1@nixpkgs.nixlore.dev>
In-Reply-To: <207486@nixpkgs.nixlore.dev>
References: <207486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207486/commits/6ed75a168dd1665fa640f3790bd861c5e1d8eeaa
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/macos-builder.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
index 77f3224a7294..321fd52e50aa 100644
--- a/nixos/modules/profiles/macos-builder.nix
+++ b/nixos/modules/profiles/macos-builder.nix
@@ -36,11 +36,14 @@ in
   #
   # This works around that by using a public DNS server other than the DNS
   # server that QEMU provides (normally 10.0.2.3)
-  networking.nameservers = [ "8.8.8.8" ];
+  networking.nameservers = let
+    ns = config.networking.nameservers;
+  in if ns == [ ] then
+    [ "8.8.8.8" ]
+    else
+     ns;
 
   nix.settings = {
-    auto-optimise-store = true;
-
     min-free = 1024 * 1024 * 1024;
 
     max-free = 3 * 1024 * 1024 * 1024;
@@ -62,11 +65,11 @@ in
 
       # This installCredentials script is written so that it's as easy as
       # possible for a user to audit before confirming the `sudo`
-      installCredentials = pkgs.writeShellScript "install-credentials" ''
-        KEYS="''${1}"
-        INSTALL=${hostPkgs.coreutils}/bin/install
-        "''${INSTALL}" -g nixbld -m 600 "''${KEYS}/${user}_${keyType}" ${privateKey}
-        "''${INSTALL}" -g nixbld -m 644 "''${KEYS}/${user}_${keyType}.pub" ${publicKey}
+      installCredentials = let
+        install = hostPkgs.coreutils}/bin/install;
+      in pkgs.writeShellScript "install-credentials" ''
+        "${install}" -g nixbld -m 600 "''${1}/${user}_${keyType}" ${privateKey}
+        "${install}" -g nixbld -m 644 "''${1}/${user}_${keyType}.pub" ${publicKey}
       '';
 
       hostPkgs = config.virtualisation.host.pkgs;
@@ -93,7 +96,7 @@ in
         };
       });
 
-  system.stateVersion = "22.05";
+  inherit (config.system) stateVersion;
 
   users.users."${user}"= {
     isNormalUser = true;
