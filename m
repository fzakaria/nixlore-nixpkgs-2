From: "Philipp Mildenberger" <philipp@mildenberger.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sanoid: add options for frequent snapshots of datasets
Date: Fri, 29 Oct 2021 23:56:42 +0000
Message-ID: <143781.patch.a2885d1ddbbb@nixpkgs.nixlore.dev>
In-Reply-To: <143781@nixpkgs.nixlore.dev>
References: <143781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143781/commits/a2885d1ddbbb5a5d321e19a3fb13e45ce1068f15
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ben Wolsieffer <benwolsieffer@gmail.com>
---
 nixos/modules/services/backup/sanoid.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
index e70063415ec0..e93fd9a69041 100644
--- a/nixos/modules/services/backup/sanoid.nix
+++ b/nixos/modules/services/backup/sanoid.nix
@@ -11,6 +11,21 @@ let
     };
 
   commonOptions = {
+    frequent_period = mkOption {
+      description = ''
+        Period in minutes for frequent snapshots,
+        <varname>services.sanoid.interval</varname> should be less than or equal to this
+      '';
+      type = with types; nullOr (ints.between 1 59);
+      default = null;
+    };
+
+    frequently = mkOption {
+      description = "Number of frequent snapshots.";
+      type = with types; nullOr ints.unsigned;
+      default = null;
+    };
+
     hourly = mkOption {
       description = "Number of hourly snapshots.";
       type = with types; nullOr ints.unsigned;
