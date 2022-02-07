From: "Yueh-Shun Li" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/modules/programs/singularity.nix: format expression
Date: Mon, 07 Feb 2022 16:20:35 +0000
Message-ID: <158486.patch.136bbe260598@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486/commits/136bbe260598e4497cd6c8973480277e8a030274
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/singularity.nix | 27 ++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/programs/singularity.nix b/nixos/modules/programs/singularity.nix
index 9648d0c27874..e1530e604fe6 100644
--- a/nixos/modules/programs/singularity.nix
+++ b/nixos/modules/programs/singularity.nix
@@ -3,32 +3,35 @@
 with lib;
 let
   cfg = config.programs.singularity;
-  singularity = pkgs.singularity.overrideAttrs (attrs : {
+  singularity = pkgs.singularity.overrideAttrs (attrs: {
     installPhase = attrs.installPhase + ''
       mv $out/libexec/singularity/bin/starter-suid $out/libexec/singularity/bin/starter-suid.orig
       ln -s /run/wrappers/bin/singularity-suid $out/libexec/singularity/bin/starter-suid
     '';
   });
-in {
+in
+{
+
   options.programs.singularity = {
     enable = mkEnableOption (lib.mdDoc "Singularity");
   };
 
   config = mkIf cfg.enable {
-      environment.systemPackages = [ singularity ];
-      security.wrappers.singularity-suid =
-      { setuid = true;
+    environment.systemPackages = [ singularity ];
+    security.wrappers.singularity-suid =
+      {
+        setuid = true;
         owner = "root";
         group = "root";
         source = "${singularity}/libexec/singularity/bin/starter-suid.orig";
       };
-      systemd.tmpfiles.rules = [
-        "d /var/singularity/mnt/session 0770 root root -"
-        "d /var/singularity/mnt/final 0770 root root -"
-        "d /var/singularity/mnt/overlay 0770 root root -"
-        "d /var/singularity/mnt/container 0770 root root -"
-        "d /var/singularity/mnt/source 0770 root root -"
-      ];
+    systemd.tmpfiles.rules = [
+      "d /var/singularity/mnt/session 0770 root root -"
+      "d /var/singularity/mnt/final 0770 root root -"
+      "d /var/singularity/mnt/overlay 0770 root root -"
+      "d /var/singularity/mnt/container 0770 root root -"
+      "d /var/singularity/mnt/source 0770 root root -"
+    ];
   };
 
 }
