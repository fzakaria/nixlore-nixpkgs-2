From: "Yannick Markus" <ym@ymarkus.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sanoid: add `frequently` option
Date: Tue, 13 Jul 2021 09:08:54 +0000
Message-ID: <130082.patch.891f0296874d@nixpkgs.nixlore.dev>
In-Reply-To: <130082@nixpkgs.nixlore.dev>
References: <130082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130082/commits/891f0296874d53d251df70fb961135a6943f2e8c
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/sanoid.nix | 17 ++++++++++++++++-
 nixos/tests/sanoid.nix                   |  3 +++
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
index be44a43b6d3f..c5f817b87cc9 100644
--- a/nixos/modules/services/backup/sanoid.nix
+++ b/nixos/modules/services/backup/sanoid.nix
@@ -10,7 +10,22 @@ let
       description = "dataset/template options";
     };
 
-  commonOptions = {
+  commonOptions = rec {
+    frequently = mkOption {
+      description = "Number of frequent snapshots. The interval is defined by <option>frequent_period</option>.";
+      type = with types; nullOr ints.unsigned;
+      default = null;
+    };
+
+    frequent_period = mkOption {
+      description = ''
+        Interval for frequent snapshots. Remember to also change <option>services.sanoid.interval</option> if needed.
+        See <link xlink:href="https://github.com/jimsalterjrs/sanoid/blob/master/sanoid.defaults.conf"/> for examples.
+      '';
+      type = with types; nullOr ints.unsigned;
+      default = null;
+    };
+
     hourly = mkOption {
       description = "Number of hourly snapshots.";
       type = with types; nullOr ints.unsigned;
diff --git a/nixos/tests/sanoid.nix b/nixos/tests/sanoid.nix
index 1983945915fe..78593210de1d 100644
--- a/nixos/tests/sanoid.nix
+++ b/nixos/tests/sanoid.nix
@@ -25,7 +25,10 @@ in {
 
       services.sanoid = {
         enable = true;
+        interval = "*:0/15";
         templates.test = {
+          frequently = 4;
+          frequent_period = 15;
           hourly = 12;
           daily = 1;
           monthly = 1;
