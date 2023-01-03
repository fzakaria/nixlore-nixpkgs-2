From: "Max Fan" <git@max.fan>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/borgmatic: expose backup frequency interval
Date: Tue, 03 Jan 2023 04:18:19 +0000
Message-ID: <208841.patch.0cb576858978@nixpkgs.nixlore.dev>
In-Reply-To: <208841@nixpkgs.nixlore.dev>
References: <208841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208841/commits/0cb5768589786aea053210ebe3eb25eab8667f8a
X-GitHub-Login: InnovativeInventor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous default Borgmatic systemd files defaults to daily backups.
This exposes the option to supply a different backup frequency (e.g.
hourly).
---
 nixos/modules/services/backup/borgmatic.nix | 12 ++++++++++++
 pkgs/tools/backup/borgmatic/default.nix     |  1 -
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
index 73c4acda3936..9367e1e0876c 100644
--- a/nixos/modules/services/backup/borgmatic.nix
+++ b/nixos/modules/services/backup/borgmatic.nix
@@ -10,6 +10,16 @@ in {
   options.services.borgmatic = {
     enable = mkEnableOption (lib.mdDoc "borgmatic");
 
+    frequency = mkOption {
+      default = "daily";
+      type = types.str;
+      description = lib.mdDoc ''
+        Frequency at which borgmatic should be run. See 
+	https://man7.org/linux/man-pages/man7/systemd.time.7.html for 
+	options.
+      '';
+    };
+
     settings = mkOption {
       description = lib.mdDoc ''
         See https://torsion.org/borgmatic/docs/reference/configuration/
@@ -54,5 +64,7 @@ in {
 
     systemd.packages = [ pkgs.borgmatic ];
 
+    systemd.services.borgmatic.startAt = cfg.frequency;
+
   };
 }
diff --git a/pkgs/tools/backup/borgmatic/default.nix b/pkgs/tools/backup/borgmatic/default.nix
index bd41dd4854cb..ddbe5a565d84 100644
--- a/pkgs/tools/backup/borgmatic/default.nix
+++ b/pkgs/tools/backup/borgmatic/default.nix
@@ -33,7 +33,6 @@ python3Packages.buildPythonApplication rec {
       --bash <($out/bin/borgmatic --bash-completion)
 
     mkdir -p $out/lib/systemd/system
-    cp sample/systemd/borgmatic.timer $out/lib/systemd/system/
     substitute sample/systemd/borgmatic.service \
                $out/lib/systemd/system/borgmatic.service \
                --replace /root/.local/bin/borgmatic $out/bin/borgmatic \
