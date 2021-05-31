From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupg module: build custom pinentry for specified flavor only
Date: Mon, 31 May 2021 18:10:57 +0000
Message-ID: <125112.patch.4184e9ba53c2@nixpkgs.nixlore.dev>
In-Reply-To: <125112@nixpkgs.nixlore.dev>
References: <125112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125112/commits/4184e9ba53c2a7ebfae120dbb52f28088a8c540a
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/gnupg.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
index ce8799b21d69..e1ade9dbfd19 100644
--- a/nixos/modules/programs/gnupg.nix
+++ b/nixos/modules/programs/gnupg.nix
@@ -91,12 +91,16 @@ in
     };
   };
 
-  config = mkIf cfg.agent.enable {
+  config = let
+    pinentry = pkgs.pinentry.override {
+      enabledFlavors = [ cfg.agent.pinentryFlavor ];
+    };
+  in mkIf cfg.agent.enable {
     # This overrides the systemd user unit shipped with the gnupg package
     systemd.user.services.gpg-agent = mkIf (cfg.agent.pinentryFlavor != null) {
       serviceConfig.ExecStart = [ "" ''
         ${cfg.package}/bin/gpg-agent --supervised \
-          --pinentry-program ${pkgs.pinentry.${cfg.agent.pinentryFlavor}}/bin/pinentry
+          --pinentry-program ${pinentry.${cfg.agent.pinentryFlavor}}/bin/pinentry
       '' ];
     };
 
