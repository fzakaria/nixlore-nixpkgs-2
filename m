From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/thefuck: run thefuck on system build only
Date: Tue, 09 Jun 2020 16:17:27 +0000
Message-ID: <89943.patch.69c46438cf75@nixpkgs.nixlore.dev>
In-Reply-To: <89943@nixpkgs.nixlore.dev>
References: <89943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89943/commits/69c46438cf75f8578264385b1da7348ff6a9de07
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/thefuck.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/programs/thefuck.nix b/nixos/modules/programs/thefuck.nix
index b909916158d3..890173e8175c 100644
--- a/nixos/modules/programs/thefuck.nix
+++ b/nixos/modules/programs/thefuck.nix
@@ -6,8 +6,8 @@ let
   prg = config.programs;
   cfg = prg.thefuck;
 
-  initScript = ''
-    eval $(${pkgs.thefuck}/bin/thefuck --alias ${cfg.alias})
+  initScript = pkgs.runCommand "fuck.sh"{}''
+    ${pkgs.thefuck}/bin/thefuck --alias ${cfg.alias} > $out
   '';
 in
   {
@@ -30,10 +30,10 @@ in
     config = mkIf cfg.enable {
       environment.systemPackages = with pkgs; [ thefuck ];
 
-      programs.bash.interactiveShellInit = initScript;
-      programs.zsh.interactiveShellInit = mkIf prg.zsh.enable initScript;
-      programs.fish.interactiveShellInit = mkIf prg.fish.enable ''
-        ${pkgs.thefuck}/bin/thefuck --alias | source
-      '';
+      environment.shellFiles =  [ {
+        bash_interactiveShellInit = initScript;
+        fish_interactiveShellInit = initScript;
+        zsh_interactiveShellInit = initScript;
+      } ];
     };
   }
