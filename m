From: "Finn Behrens" <me@kloenk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pleroma: move cookie into package
Date: Wed, 12 Jan 2022 10:20:20 +0000
Message-ID: <154740.patch.97c77eabee25@nixpkgs.nixlore.dev>
In-Reply-To: <154740@nixpkgs.nixlore.dev>
References: <154740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154740/commits/97c77eabee254bfbf1752cf2005f6f48a137f10d
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pleroma.nix | 25 +++++++++++++------
 ...SE_COOKIE-to-var-lib-pleroma-.cookie.patch | 24 ++++++++++++++++++
 pkgs/servers/pleroma/default.nix              |  2 ++
 3 files changed, 44 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/servers/pleroma/0001-nixos-move-RELEASE_COOKIE-to-var-lib-pleroma-.cookie.patch

diff --git a/nixos/modules/services/networking/pleroma.nix b/nixos/modules/services/networking/pleroma.nix
index 9b8382392c0a..1b90249db3c1 100644
--- a/nixos/modules/services/networking/pleroma.nix
+++ b/nixos/modules/services/networking/pleroma.nix
@@ -32,6 +32,15 @@ in {
         description = "Directory where the pleroma service will save the uploads and static files.";
       };
 
+      cookie = mkOption {
+        type = types.nullOr (types.oneOf [ types.str types.path ]);
+        default = null;
+        description = ''
+          Override the release cookie used for pleroma. If it's a path the content will be used.
+          Pleroma will read the Cookie from /var/lib/pleroma/.cookie if this is not set.
+        '';
+      };
+
       configs = mkOption {
         type = with types; listOf str;
         description = ''
@@ -100,7 +109,6 @@ in {
       after = [ "network-online.target" "postgresql.service" ];
       wantedBy = [ "multi-user.target" ];
       restartTriggers = [ config.environment.etc."/pleroma/config.exs".source ];
-      environment.RELEASE_COOKIE = "/var/lib/pleroma/.cookie";
       serviceConfig = {
         User = cfg.user;
         Group = cfg.group;
@@ -117,12 +125,13 @@ in {
         # has not been updated. But the no-op process is pretty fast.
         # Better be safe than sorry migration-wise.
         ExecStartPre =
-          let preScript = pkgs.writers.writeBashBin "pleromaStartPre" ''
-            if [ ! -f /var/lib/pleroma/.cookie ]
-            then
-              echo "Creating cookie file"
-              dd if=/dev/urandom bs=1 count=16 | hexdump -e '16/1 "%02x"' > /var/lib/pleroma/.cookie
-            fi
+          let preScript = pkgs.writers.writeBashBin "pleromaStartPre" (if cfg.cookie == null then ''
+              if [ ! -f /var/lib/pleroma/.cookie ]
+              then
+                echo "Creating cookie file"
+                dd if=/dev/urandom bs=1 count=16 | hexdump -e '16/1 "%02x"' > /var/lib/pleroma/.cookie
+              fi
+            '' else "") + ''
             ${cfg.package}/bin/pleroma_ctl migrate
           '';
           in "${preScript}/bin/pleromaStartPre";
@@ -141,6 +150,8 @@ in {
         NoNewPrivileges = true;
         CapabilityBoundingSet = "~CAP_SYS_ADMIN";
       };
+    } // lib.mkIf (cfg.cookie != null) {
+      environment.RELEASE_COOKIE = cfg.cookie;
     };
 
   };
diff --git a/pkgs/servers/pleroma/0001-nixos-move-RELEASE_COOKIE-to-var-lib-pleroma-.cookie.patch b/pkgs/servers/pleroma/0001-nixos-move-RELEASE_COOKIE-to-var-lib-pleroma-.cookie.patch
new file mode 100644
index 000000000000..5318a76f0863
--- /dev/null
+++ b/pkgs/servers/pleroma/0001-nixos-move-RELEASE_COOKIE-to-var-lib-pleroma-.cookie.patch
@@ -0,0 +1,24 @@
+From d49df5552a27e5591ce415062a8e3fbe331edd98 Mon Sep 17 00:00:00 2001
+From: Finn Behrens <me@kloenk.dev>
+Date: Wed, 12 Jan 2022 11:03:21 +0100
+Subject: [PATCH] nixos: move RELEASE_COOKIE to /var/lib/pleroma/.cookie
+
+---
+ rel/env.sh.eex | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/rel/env.sh.eex b/rel/env.sh.eex
+index e1b87102d..7a66fff75 100644
+--- a/rel/env.sh.eex
++++ b/rel/env.sh.eex
+@@ -10,3 +10,7 @@
+ # Set the release to work across nodes
+ export RELEASE_DISTRIBUTION="${RELEASE_DISTRIBUTION:-name}"
+ export RELEASE_NODE="${RELEASE_NODE:-<%= @release.name %>@127.0.0.1}"
++export RELEASE_COOKIE="${RELEASE_COOKIE:-/var/lib/<%= @release.name %>/.cookie}"
++if [ -f "$RELEASE_COOKIE" ]; then
++  export RELEASE_COOKIE="$(cat $RELEASE_COOKIE)"
++fi
+-- 
+2.32.0 (Apple Git-132)
+
diff --git a/pkgs/servers/pleroma/default.nix b/pkgs/servers/pleroma/default.nix
index ec7de2ac57cd..f73eab0ff8fa 100644
--- a/pkgs/servers/pleroma/default.nix
+++ b/pkgs/servers/pleroma/default.nix
@@ -17,6 +17,8 @@ beamPackages.mixRelease rec {
     sha256 = "sha256-RcqqNNNCR4cxETUCyjChkpq+cQ1QzNOHHzdqBLtOc6g=";
   };
 
+  patches = [ ./0001-nixos-move-RELEASE_COOKIE-to-var-lib-pleroma-.cookie.patch ];
+
   mixNixDeps = import ./mix.nix {
     inherit beamPackages lib;
     overrides = (final: prev: {
