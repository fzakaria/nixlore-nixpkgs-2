From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/28] nixos/thefuck: adding options, using shellPkgs
Date: Mon, 25 Jan 2021 12:11:17 +0000
Message-ID: <110762.patch.ddba87e9d3db@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/ddba87e9d3db893e563468301ead16f37de340de
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/thefuck.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/thefuck.nix b/nixos/modules/programs/thefuck.nix
index 18d09e26866c..18602f5caed0 100644
--- a/nixos/modules/programs/thefuck.nix
+++ b/nixos/modules/programs/thefuck.nix
@@ -27,14 +27,17 @@ in
             The default value is `fuck`, but you can use anything else as well.
           '';
         };
+        recursive = mkEnableOption "recursively applying rules untilthe command runs";
+        noConfirm = mkEnableOption "applying rules automatically, without any user confirmation";
+        instantMode = mkEnableOption ''
+          the experimental instant mode, that reduces evaluation times by logging shell output
+          instead of re-running the command itself
+        '';
       };
     };
 
     config = mkIf cfg.enable {
       environment.systemPackages = with pkgs; [ thefuck ];
-
-      programs.bash.interactiveShellInit = bashAndZshInitScript;
-      programs.zsh.interactiveShellInit = mkIf prg.zsh.enable bashAndZshInitScript;
-      programs.fish.interactiveShellInit = mkIf prg.fish.enable fishInitScript;
+      environment.shellPkgs = [(pkgs.thefuck.mkShellPkg cfg)];
     };
   }
