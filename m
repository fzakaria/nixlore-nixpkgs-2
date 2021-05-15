From: "blargg" <tomjankauski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] (nixos/systemd): Add Persistent for services.
Date: Sat, 15 May 2021 20:29:20 +0000
Message-ID: <123158.patch.2bbdb2d50fe5@nixpkgs.nixlore.dev>
In-Reply-To: <123158@nixpkgs.nixlore.dev>
References: <123158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123158/commits/2bbdb2d50fe515cc9fde2b33b3b332f2cb7fbbd6
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Persistent will check on startup if a timer trigger was missed while the
timer was inactive and trigger the timer once if it was.  This is useful
for computers to catch up on missed automated tasks from while they were
shut down.
---
 .../modules/system/boot/systemd-unit-options.nix  | 15 +++++++++++++++
 nixos/modules/system/boot/systemd.nix             |  2 ++
 2 files changed, 17 insertions(+)

diff --git a/nixos/modules/system/boot/systemd-unit-options.nix b/nixos/modules/system/boot/systemd-unit-options.nix
index 4154389b2ce5..78f0d0f9e01f 100644
--- a/nixos/modules/system/boot/systemd-unit-options.nix
+++ b/nixos/modules/system/boot/systemd-unit-options.nix
@@ -371,6 +371,21 @@ in rec {
       apply = v: if isList v then v else [ v ];
     };
 
+    persistent = mkOption {
+      type = types.bool;
+      default = false;
+      example = "true";
+      description = ''
+        When the timer is activated, trigger immediately if the timer would have
+        triggered at least once while the timer was inactive. Can be useful to
+        trigger missed runs of a service while the system was powered down. See
+        <citerefentry><refentrytitle>systemd.timer</refentrytitle>
+        <manvolnum>5</manvolnum></citerefentry>. This is equivalent to adding a
+        corresponding timer unit with <option>Persistent</option> set to the
+        value given here.
+      '';
+    };
+
   };
 
 
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index d4ae4c93468f..6b914bb5bd28 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -1134,6 +1134,7 @@ in
       mapAttrs (name: service:
         { wantedBy = [ "timers.target" ];
           timerConfig.OnCalendar = service.startAt;
+          timerConfig.Persistent = service.persistent;
         })
         (filterAttrs (name: service: service.enable && service.startAt != []) cfg.services);
 
@@ -1142,6 +1143,7 @@ in
       mapAttrs (name: service:
         { wantedBy = [ "timers.target" ];
           timerConfig.OnCalendar = service.startAt;
+          timerConfig.Persistent = service.persistent;
         })
         (filterAttrs (name: service: service.startAt != []) cfg.user.services);
 
