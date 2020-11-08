From: "Philipp" <philipp+dev@xndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] nixos/murmur: add murmur group, don't run as nogroup
Date: Sun, 08 Nov 2020 16:26:34 +0000
Message-ID: <103150.patch.da973f9971ef@nixpkgs.nixlore.dev>
In-Reply-To: <103150@nixpkgs.nixlore.dev>
References: <103150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103150/commits/da973f9971ef1a01645214ffa02a6c8d8a453be8
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #101980

(cherry picked from commit fc856b89e5b4c8a90d643f71029a125c72a244a2)
---
 nixos/modules/misc/ids.nix                   | 2 +-
 nixos/modules/services/networking/murmur.nix | 5 +++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index bfad235023be..92bd8f30a100 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -468,7 +468,7 @@ in
       #minecraft = 114; # unused
       vault = 115;
       #ripped = 116; # unused
-      #murmur = 117; # unused
+      murmur = 117;
       foundationdb = 118;
       newrelic = 119;
       starbound = 120;
diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
index 3054ae1b201f..abef13dc0b48 100644
--- a/nixos/modules/services/networking/murmur.nix
+++ b/nixos/modules/services/networking/murmur.nix
@@ -250,6 +250,10 @@ in
       home            = "/var/lib/murmur";
       createHome      = true;
       uid             = config.ids.uids.murmur;
+      group           = "murmur";
+    };
+    users.groups.murmur = {
+      gid             = config.ids.gids.murmur;
     };
 
     systemd.services.murmur = {
@@ -263,6 +267,7 @@ in
         PIDFile   = mkIf forking "/run/murmur/murmurd.pid";
         RuntimeDirectory = mkIf forking "murmur";
         User      = "murmur";
+        Group     = "murmur";
         ExecStart = "${pkgs.murmur}/bin/murmurd -ini ${configFile}";
       };
     };
