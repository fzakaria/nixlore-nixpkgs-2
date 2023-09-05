From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinc: Add `notify` option to make the systemd service of type "notify"
Date: Tue, 05 Sep 2023 19:06:26 +0000
Message-ID: <253496.patch.db3cf50b8fbf@nixpkgs.nixlore.dev>
In-Reply-To: <253496@nixpkgs.nixlore.dev>
References: <253496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253496/commits/db3cf50b8fbfd9b0edbb7090eedfc682b880cfec
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tinc.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/tinc.nix b/nixos/modules/services/networking/tinc.nix
index 7db83e6a584ba..0fff3d48951ce 100644
--- a/nixos/modules/services/networking/tinc.nix
+++ b/nixos/modules/services/networking/tinc.nix
@@ -279,6 +279,16 @@ in
               '';
             };
 
+            notify = mkOption {
+              default = false;
+              type = types.bool;
+              description = lib.mdDoc ''
+                Whether to set the system service type to "notify"; enable this if you want
+                to use system-notify in your tinc-up hook to tell systemd when the VPN interface
+                is up.
+              '';
+            };
+
             package = mkOption {
               type = types.package;
               default = pkgs.tinc_pre;
@@ -378,7 +388,11 @@ in
           reloadTriggers = mkIf (versionAtLeast version "1.1pre") [ (builtins.toJSON etcConfig) ];
           restartTriggers = mkIf (versionOlder version "1.1pre") [ (builtins.toJSON etcConfig) ];
           serviceConfig = {
-            Type = "simple";
+            Type = if data.notify then "notify" else "simple";
+            NotifyAccess = "all";
+            # systemd docs do not state whether `PIDFile` is used when `Type != forking`,
+            # but since we know where Tinc puts its PID file, we might as well set that here.
+            PIDFile = "/run/tinc.${network}.pid";
             Restart = "always";
             RestartSec = "3";
             ExecReload = mkIf (versionAtLeast version "1.1pre") "${data.package}/bin/tinc -n ${network} reload";
