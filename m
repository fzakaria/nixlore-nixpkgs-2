From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/thefuck: fix programs.thefuck.alias for fish
Date: Sun, 01 May 2022 16:11:19 +0000
Message-ID: <171152.patch.9add6bdfc8ef@nixpkgs.nixlore.dev>
In-Reply-To: <171152@nixpkgs.nixlore.dev>
References: <171152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171152/commits/9add6bdfc8eff26a0ecbd9efbb74f9397dafa89c
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option was previously ignored when using fish as the shell.
---
 nixos/modules/programs/thefuck.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/thefuck.nix b/nixos/modules/programs/thefuck.nix
index b909916158d3..fa5f8290c622 100644
--- a/nixos/modules/programs/thefuck.nix
+++ b/nixos/modules/programs/thefuck.nix
@@ -33,7 +33,7 @@ in
       programs.bash.interactiveShellInit = initScript;
       programs.zsh.interactiveShellInit = mkIf prg.zsh.enable initScript;
       programs.fish.interactiveShellInit = mkIf prg.fish.enable ''
-        ${pkgs.thefuck}/bin/thefuck --alias | source
+        ${pkgs.thefuck}/bin/thefuck --alias ${cfg.alias} | source
       '';
     };
   }
