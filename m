From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/gnupg: fix gpg-agent when pinentryFlavor is null
Date: Fri, 30 Jun 2023 11:13:17 +0000
Message-ID: <240708.patch.3d4f3068fd2d@nixpkgs.nixlore.dev>
In-Reply-To: <240708@nixpkgs.nixlore.dev>
References: <240708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240708/commits/3d4f3068fd2df3a6268f4f5a952026932991a6f0
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

8ea644997f7d92cac129ddbfab14b33997038dae moved the configuration outside
the pinentryFlavor check, causing evaluation to fail when it was set to
null.

960a5142aa812a2df307a6fab65b25ad698e13b5 removed the upstream systemd
units, causing gpg-agent.service to be conditional on pinentryFlavor.
---
 nixos/modules/programs/gnupg.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
index 3dfc53c52612..570b234b4818 100644
--- a/nixos/modules/programs/gnupg.nix
+++ b/nixos/modules/programs/gnupg.nix
@@ -94,12 +94,13 @@ in
   };
 
   config = mkIf cfg.agent.enable {
-    environment.etc."gnupg/gpg-agent.conf".text = ''
+    environment.etc."gnupg/gpg-agent.conf".text =
+      lib.optionalString (cfg.agent.pinentryFlavor != null) ''
       pinentry-program ${pkgs.pinentry.${cfg.agent.pinentryFlavor}}/bin/pinentry
     '';
 
     # This overrides the systemd user unit shipped with the gnupg package
-    systemd.user.services.gpg-agent = mkIf (cfg.agent.pinentryFlavor != null) {
+    systemd.user.services.gpg-agent = {
       unitConfig = {
         Description = "GnuPG cryptographic agent and passphrase cache";
         Documentation = "man:gpg-agent(1)";
