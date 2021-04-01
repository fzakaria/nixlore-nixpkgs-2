From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kmein@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/moodle-dl: add notifyOnly option
Date: Thu, 01 Apr 2021 04:59:16 +0000
Message-ID: <118192.patch.f063bceb82e1@nixpkgs.nixlore.dev>
In-Reply-To: <118192@nixpkgs.nixlore.dev>
References: <118192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118192/commits/f063bceb82e1d7f4fff0267fc9fdbdb959d9e109
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/moodle-dl.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/moodle-dl.nix b/nixos/modules/services/networking/moodle-dl.nix
index 659d823941c3..3d6d0ad84c6a 100644
--- a/nixos/modules/services/networking/moodle-dl.nix
+++ b/nixos/modules/services/networking/moodle-dl.nix
@@ -19,6 +19,14 @@ in {
         '';
       };
 
+      notifyOnly = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Whether to notify about changes without downloading any files.
+        '';
+      };
+
       startAt = mkOption {
         type = with types; either str (listOf str);
         description = "When to run moodle-dl. See systemd.time(7) for the format.";
@@ -61,7 +69,7 @@ in {
           User = config.users.users.moodle-dl.name;
           Group = config.users.groups.moodle-dl.name;
           WorkingDirectory = cfg.directory;
-          ExecStart = "${cfg.package}/bin/moodle-dl";
+          ExecStart = "${cfg.package}/bin/moodle-dl ${lib.optionalString cfg.notifyOnly "--without-downloading-files"}";
           ExecStartPre = "${pkgs.coreutils}/bin/ln -sfn ${toString moodle-dl-json} ${cfg.directory}/config.json";
         }
         (mkIf (cfg.directory == stateDirectoryDefault) { StateDirectory = "moodle-dl"; })
