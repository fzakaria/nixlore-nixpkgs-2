From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pppd: add a new waitUntilReady option using the pppd systemd support
Date: Mon, 10 Jul 2023 22:39:58 +0000
Message-ID: <242726.patch.86aafd7e7a62@nixpkgs.nixlore.dev>
In-Reply-To: <242726@nixpkgs.nixlore.dev>
References: <242726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242726/commits/86aafd7e7a621ea94a68f5df2b2dfe4d301c1ca7
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/release-notes/rl-2311.section.md |  5 +++++
 nixos/modules/services/networking/pppd.nix      | 17 ++++++++++++++++-
 nixos/tests/pppd.nix                            |  1 +
 3 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 94471eddf168..636b82c3d5dc 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -100,6 +100,11 @@ The module update takes care of the new config syntax and the data itself (user
 
 - `programs.gnupg.agent.pinentryFlavor` is now set in `/etc/gnupg/gpg-agent.conf`, and will no longer take precedence over a `pinentry-program` set in `~/.gnupg/gpg-agent.conf`.
 
+- `PPP` links configured via `services.pppd.*` can now be configured to
+  `waitUntilReady`. This prevents the associated systemd service from reporting
+  readiness until the network interface is ready and a link is established.
+  This can be used to better order service dependencies on startup.
+
 ## Nixpkgs internals {#sec-release-23.11-nixpkgs-internals}
 
 - The `qemu-vm.nix` module by default now identifies block devices via
diff --git a/nixos/modules/services/networking/pppd.nix b/nixos/modules/services/networking/pppd.nix
index 75fc04c67571..707cc55009bb 100644
--- a/nixos/modules/services/networking/pppd.nix
+++ b/nixos/modules/services/networking/pppd.nix
@@ -49,6 +49,17 @@ in
                 description = lib.mdDoc "Whether the PPP session is automatically started at boot time.";
               };
 
+              waitUntilReady = mkOption {
+                type = types.bool;
+                default = false;
+                example = true;
+                description = lib.mdDoc ''
+                  Whether to wait until a link is established before
+                  considering the systemd unit to be ready. This can be used
+                  to provide better startup ordering between services.
+                '';
+              };
+
               config = mkOption {
                 type = types.lines;
                 default = "";
@@ -65,7 +76,10 @@ in
 
     mkEtc = peerCfg: {
       name = "ppp/peers/${peerCfg.name}";
-      value.text = peerCfg.config;
+      value.text = ''
+        ${peerCfg.config}
+        ${lib.optionalString peerCfg.waitUntilReady "up_sdnotify"}
+      '';
     };
 
     mkSystemd = peerCfg: {
@@ -94,6 +108,7 @@ in
           ExecStart = "${getBin cfg.package}/sbin/pppd call ${peerCfg.name} nodetach nolog";
           Restart = "always";
           RestartSec = 5;
+          Type = if peerCfg.waitUntilReady then "notify" else "simple";
 
           AmbientCapabilities = capabilities;
           CapabilityBoundingSet = capabilities;
diff --git a/nixos/tests/pppd.nix b/nixos/tests/pppd.nix
index d599f918036f..abffea2bf744 100644
--- a/nixos/tests/pppd.nix
+++ b/nixos/tests/pppd.nix
@@ -50,6 +50,7 @@ import ./make-test-python.nix (
               noauth
               debug
             '';
+            waitUntilReady = true;
           };
         };
         environment.etc."ppp/chap-secrets" = chap-secrets;
