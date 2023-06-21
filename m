From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] nixos/gpg-agent: move pinentry-program to /etc/gnupg/gpg-agent.conf
Date: Wed, 21 Jun 2023 01:43:30 +0000
Message-ID: <238858.patch.2759ee0362eb@nixpkgs.nixlore.dev>
In-Reply-To: <238858@nixpkgs.nixlore.dev>
References: <238858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238858/commits/2759ee0362eb6cdef97168d4a4eec29bb363cfe6
X-GitHub-Login: mccurdyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/gnupg.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
index aa71f5249b73..3dfc53c52612 100644
--- a/nixos/modules/programs/gnupg.nix
+++ b/nixos/modules/programs/gnupg.nix
@@ -94,6 +94,10 @@ in
   };
 
   config = mkIf cfg.agent.enable {
+    environment.etc."gnupg/gpg-agent.conf".text = ''
+      pinentry-program ${pkgs.pinentry.${cfg.agent.pinentryFlavor}}/bin/pinentry
+    '';
+
     # This overrides the systemd user unit shipped with the gnupg package
     systemd.user.services.gpg-agent = mkIf (cfg.agent.pinentryFlavor != null) {
       unitConfig = {
@@ -102,10 +106,7 @@ in
         Requires = [ "gpg-agent.socket" ];
       };
       serviceConfig = {
-        ExecStart = ''
-          ${cfg.package}/bin/gpg-agent --supervised \
-            --pinentry-program ${pkgs.pinentry.${cfg.agent.pinentryFlavor}}/bin/pinentry
-        '';
+        ExecStart = "${cfg.package}/bin/gpg-agent --supervised";
         ExecReload = "${cfg.package}/bin/gpgconf --reload gpg-agent";
       };
     };
