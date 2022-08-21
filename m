From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sanoid: add support for frequent (sub-hourly) snapshots
Date: Sun, 21 Aug 2022 04:05:22 +0000
Message-ID: <187683.patch.3db7e41ea2c1@nixpkgs.nixlore.dev>
In-Reply-To: <187683@nixpkgs.nixlore.dev>
References: <187683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187683/commits/3db7e41ea2c1b188c377333ad80cac2c762bbb99
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream Sanoid introduced support for sub-hourly snapshots in
https://github.com/jimsalterjrs/sanoid/pull/157. This change adds
support for them in the NixOS module.
---
 nixos/modules/services/backup/sanoid.nix | 12 ++++++++++++
 nixos/tests/sanoid.nix                   |  2 ++
 2 files changed, 14 insertions(+)

diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
index 0c01aa57f7e9..b085654d908a 100644
--- a/nixos/modules/services/backup/sanoid.nix
+++ b/nixos/modules/services/backup/sanoid.nix
@@ -11,6 +11,18 @@ let
     };
 
   commonOptions = {
+    frequent_period = mkOption {
+      description = lib.mdDoc "Period duration (in minutes) for frequent (sub-hourly) snapshots.";
+      type = with types; nullOr ints.unsigned;
+      default = null;
+    };
+
+    frequently = mkOption {
+      description = lib.mdDoc "Number of frequent (sub-hourly) snapshots.";
+      type = with types; nullOr ints.unsigned;
+      default = null;
+    };
+
     hourly = mkOption {
       description = lib.mdDoc "Number of hourly snapshots.";
       type = with types; nullOr ints.unsigned;
diff --git a/nixos/tests/sanoid.nix b/nixos/tests/sanoid.nix
index 97833c37e6ef..b6a26ea2e7fb 100644
--- a/nixos/tests/sanoid.nix
+++ b/nixos/tests/sanoid.nix
@@ -26,6 +26,8 @@ in {
       services.sanoid = {
         enable = true;
         templates.test = {
+          frequent_period = 15;
+          frequently = 4;
           hourly = 12;
           daily = 1;
           monthly = 1;
