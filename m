From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rtkit: Disable debug logging and fix sd_notify
Date: Mon, 04 Jul 2022 10:26:35 +0000
Message-ID: <180102.patch.4ce6e2782e11@nixpkgs.nixlore.dev>
In-Reply-To: <180102@nixpkgs.nixlore.dev>
References: <180102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180102/commits/4ce6e2782e11fea24f3894c488cee1c17235f581
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/rtkit.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/nixos/modules/security/rtkit.nix b/nixos/modules/security/rtkit.nix
index ad8746808e85..77ac8d4083fa 100644
--- a/nixos/modules/security/rtkit.nix
+++ b/nixos/modules/security/rtkit.nix
@@ -32,6 +32,23 @@ with lib;
 
     systemd.packages = [ pkgs.rtkit ];
 
+    # Stop spamming the log and fix sd_notify().
+    # This bind-mounts the notify socket so the `Status` line
+    # in `systemctl status` work which makes the constant debug
+    # logging redundant.
+    # See also:
+    # - https://github.com/heftig/rtkit/issues/22
+    # - https://github.com/heftig/rtkit/issues/27
+    systemd.services.rtkit-daemon = {
+      environment.NOTIFY_SOCKET = "/fs/sd-notify";
+      serviceConfig = {
+        BindPaths = "/run/systemd/notify:/proc/fs/sd-notify";
+        TemporaryFileSystem = "/proc/fs";
+        # Only log LOG_INFO and higher
+        LogLevelMax = 6;
+      };
+    };
+
     services.dbus.packages = [ pkgs.rtkit ];
 
     users.users.rtkit =
