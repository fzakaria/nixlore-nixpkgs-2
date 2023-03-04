From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf: Install zsh completion file
Date: Sat, 04 Mar 2023 17:36:15 +0000
Message-ID: <219533.patch.631fefeddb77@nixpkgs.nixlore.dev>
In-Reply-To: <219533@nixpkgs.nixlore.dev>
References: <219533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219533/commits/631fefeddb77d969e85fd80fcf551a3fda3ebd01
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleanup `postInstall` a bit, and remove completion option from the
module, as it's always enabled.
---
 .../doc/manual/release-notes/rl-2305.section.md |  2 +-
 nixos/modules/programs/fzf.nix                  | 17 +++++++++--------
 pkgs/tools/misc/fzf/default.nix                 | 11 ++++++-----
 3 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index 3e63ddced611..1e9bcac0ef05 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -32,7 +32,7 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [Cloudlog](https://www.magicbug.co.uk/cloudlog/), a web-based Amateur Radio logging application. Available as [services.cloudlog](#opt-services.cloudlog.enable).
 
-- [fzf](https://github.com/junegunn/fzf), a command line fuzzyfinder. Available as [programs.fzf](#opt-programs.fzf.fuzzyCompletion).
+- [fzf](https://github.com/junegunn/fzf), a command line fuzzyfinder. Keybindings for Bash and Fish are available as [programs.fzf.key.keybindings](#opt-programs.fzf.keybindings).
 
 - [gmediarender](https://github.com/hzeller/gmrender-resurrect), a simple, headless UPnP/DLNA renderer.  Available as [services.gmediarender](options.html#opt-services.gmediarender.enable).
 
diff --git a/nixos/modules/programs/fzf.nix b/nixos/modules/programs/fzf.nix
index eda4eacde4ac..233b4b433334 100644
--- a/nixos/modules/programs/fzf.nix
+++ b/nixos/modules/programs/fzf.nix
@@ -3,24 +3,25 @@ with lib;
 let
   cfg = config.programs.fzf;
 in {
+  imports = [
+    (mkRemovedOptionModule [ "programs" "fzf" "fuzzyCompletion" ] "programs.fzf.fuzzyCompletion is now always enabled")
+  ];
   options = {
     programs.fzf = {
-      fuzzyCompletion = mkEnableOption (mdDoc "fuzzy completion with fzf");
       keybindings = mkEnableOption (mdDoc "fzf keybindings");
     };
   };
   config = {
-    environment.systemPackages = optional (cfg.keybindings || cfg.fuzzyCompletion) pkgs.fzf;
-    programs.bash.interactiveShellInit = optionalString cfg.fuzzyCompletion ''
-      source ${pkgs.fzf}/share/fzf/completion.bash
-    '' + optionalString cfg.keybindings ''
+    environment.systemPackages = optional (cfg.keybindings) pkgs.fzf;
+    programs.bash.interactiveShellInit = optionalString cfg.keybindings ''
       source ${pkgs.fzf}/share/fzf/key-bindings.bash
     '';
 
-    programs.zsh.interactiveShellInit = optionalString cfg.fuzzyCompletion ''
-      source ${pkgs.fzf}/share/fzf/completion.zsh
-    '' + optionalString cfg.keybindings ''
+    programs.zsh.interactiveShellInit = optionalString cfg.keybindings ''
       source ${pkgs.fzf}/share/fzf/key-bindings.zsh
+      # From some reason here only a function is defined, and we have to run it
+      # in order to actually set the bindings.
+      fzf_key_bindings
     '';
   };
   meta.maintainers = with maintainers; [ laalsaas ];
diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
index 7b59dd92df46..e762381545cd 100644
--- a/pkgs/tools/misc/fzf/default.nix
+++ b/pkgs/tools/misc/fzf/default.nix
@@ -67,11 +67,12 @@ buildGoModule rec {
 
     install -D plugin/* -t $out/share/vim-plugins/${pname}/plugin
 
-    # Install shell integrations
-    install -D shell/* -t $out/share/fzf/
-    install -D shell/key-bindings.fish $out/share/fish/vendor_functions.d/fzf_key_bindings.fish
-    mkdir -p $out/share/fish/vendor_conf.d
-    echo fzf_key_bindings > $out/share/fish/vendor_conf.d/load-fzf-key-bindings.fish
+    # Install optional shell files that enable keybinds
+    install -D shell/key-bindings.* -t $out/share/fzf/
+
+    # Install shell completion files
+    installShellCompletion --bash --name fzf.bash shell/completion.bash
+    installShellCompletion --zsh --name _fzf shell/completion.zsh
 
     cat <<SCRIPT > $out/bin/fzf-share
     #!${runtimeShell}
