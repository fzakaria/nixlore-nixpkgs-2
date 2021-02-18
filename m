From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/locale: set TZ to :/etc/localtime
Date: Thu, 18 Feb 2021 06:56:24 +0000
Message-ID: <113555.patch.174d86e86547@nixpkgs.nixlore.dev>
In-Reply-To: <113555@nixpkgs.nixlore.dev>
References: <113555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113555/commits/174d86e865473435d2aaab7e0962601bf5a5fa2e
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents glibc from calling stat() every time localtime() is
called.
This could be a significant performance problem if /etc is on an NFS
filesystem.

For systemd services, we point TZ to the actual time zone file instead
of the /etc/localtime symlink so that systemd services are restarted
if the time zone is changed.

Fixes #23053

Signed-off-by: Masanori Ogino <167209+omasanori@users.noreply.github.com>
---
 nixos/modules/config/locale.nix | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/locale.nix b/nixos/modules/config/locale.nix
index 6f0565881877..bf570ca52da4 100644
--- a/nixos/modules/config/locale.nix
+++ b/nixos/modules/config/locale.nix
@@ -74,12 +74,29 @@ in
 
   config = {
 
-    environment.sessionVariables.TZDIR = "/etc/zoneinfo";
+    environment.sessionVariables = {
+      TZDIR = "/etc/zoneinfo";
+    } // lib.optionalAttrs (config.time.timeZone != null) {
+      # TZ is set to prevent glibc from calling stat() every time localtime() is called,
+      # which can be a significant performance problem if /etc is on an NFS filesystem.
+      #
+      # We point to the /etc/localtime symlink so that we don't have to re-login to pick
+      # up a time zone change.
+      TZ = ":/etc/localtime";
+    };
 
     services.geoclue2.enable = mkIf (lcfg.provider == "geoclue2") true;
 
-    # This way services are restarted when tzdata changes.
-    systemd.globalEnvironment.TZDIR = tzdir;
+    systemd.globalEnvironment = {
+      # This way services are restarted when tzdata changes.
+      TZDIR = tzdir;
+    } // lib.optionalAttrs (config.time.timeZone != null) {
+      # See comment above about TZ.
+      # Here, we point to the actual time zone file, instead of the /etc/localtime
+      # symlink, so that systemd services are restarted automatically when the time
+      # zone changes.
+      TZ = ":/etc/zoneinfo/${config.time.timeZone}";
+    };
 
     systemd.services.systemd-timedated.environment = lib.optionalAttrs (config.time.timeZone != null) { NIXOS_STATIC_TIMEZONE = "1"; };
 
