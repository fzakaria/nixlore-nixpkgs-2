From: "Eric Wolf" <eric.wolf@vier.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/programs/gnupg: Use `--disable-ccid` if pcscd is enabled.
Date: Mon, 01 Aug 2022 07:54:14 +0000
Message-ID: <184493.patch.6ea2c531ba3a@nixpkgs.nixlore.dev>
In-Reply-To: <184493@nixpkgs.nixlore.dev>
References: <184493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184493/commits/6ea2c531ba3af383699bdb0b3b1038d87bfc55b3
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If pcscd is enabled, we disable the integrated support for CCID
compliant reades in scdaemon started by gpg-agent. So it
falls back to using pcscd.

Otherwise scdaemon and pcscd will race and only one of those
programs gets access to the smartcard.
---
 nixos/modules/programs/gnupg.nix | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
index ad27766b72ec..fbd0744affe4 100644
--- a/nixos/modules/programs/gnupg.nix
+++ b/nixos/modules/programs/gnupg.nix
@@ -19,6 +19,20 @@ let
     else
       "curses";
 
+  scdaemonDisableCcid = pkgs.stdenv.mkDerivation {
+    pname = "scdaemon-disable-ccid";
+    version = cfg.package.version;
+    phases = [ "installPhase" ];
+    nativeBuildInputs = [ pkgs.makeWrapper ];
+    installPhase = ''
+      mkdir -p $out/bin
+      makeWrapper ${cfg.package}/libexec/scdaemon $out/bin/scdaemon-disable-ccid --add-flags --disable-ccid
+    '';
+  };
+
+  gpgAgentExtraArgs =
+    (lib.optional (cfg.agent.pinentryFlavor != null) "--pinentry-program ${pkgs.pinentry.${cfg.agent.pinentryFlavor}}/bin/pinentry")
+    ++ (lib.optional config.services.pcscd.enable "--scdaemon-program ${scdaemonDisableCcid}/bin/scdaemon-disable-ccid");
 in
 
 {
@@ -94,11 +108,14 @@ in
 
   config = mkIf cfg.agent.enable {
     # This overrides the systemd user unit shipped with the gnupg package
-    systemd.user.services.gpg-agent = mkIf (cfg.agent.pinentryFlavor != null) {
-      serviceConfig.ExecStart = [ "" ''
-        ${cfg.package}/bin/gpg-agent --supervised \
-          --pinentry-program ${pkgs.pinentry.${cfg.agent.pinentryFlavor}}/bin/pinentry
-      '' ];
+    systemd.user.services.gpg-agent = mkIf (gpgAgentExtraArgs != [ ]) {
+      serviceConfig.ExecStart = [
+        ""
+        ''
+          ${cfg.package}/bin/gpg-agent --supervised \
+          ${concatStringsSep " \\\n" gpgAgentExtraArgs}
+        ''
+      ];
     };
 
     systemd.user.sockets.gpg-agent = {
