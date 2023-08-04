From: "x0ba" <x0ba@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] added metadata to t-smart-tmux-session-manager
Date: Fri, 04 Aug 2023 22:48:28 +0000
Message-ID: <247242.patch.38ba66b32a77@nixpkgs.nixlore.dev>
In-Reply-To: <247242@nixpkgs.nixlore.dev>
References: <247242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247242/commits/38ba66b32a77836e1b08fc1010cf518d8b0f0837
X-GitHub-Login: x0ba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 131 +++++++++++++++--------------
 1 file changed, 69 insertions(+), 62 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index a59ae0784ecc..5130dd8857f6 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -12,42 +12,44 @@ let
       overrideAttrs = f: mkTmuxPlugin (attrs // f attrs);
     };
 
-  mkTmuxPlugin = a@{
-    pluginName,
-    rtpFilePath ? (builtins.replaceStrings ["-"] ["_"] pluginName) + ".tmux",
-    namePrefix ? "tmuxplugin-",
-    src,
-    unpackPhase ? "",
-    configurePhase ? ":",
-    buildPhase ? ":",
-    addonInfo ? null,
-    preInstall ? "",
-    postInstall ? "",
-    path ? lib.getName pluginName,
-    ...
-  }:
+  mkTmuxPlugin =
+    a@{ pluginName
+    , rtpFilePath ? (builtins.replaceStrings [ "-" ] [ "_" ] pluginName) + ".tmux"
+    , namePrefix ? "tmuxplugin-"
+    , src
+    , unpackPhase ? ""
+    , configurePhase ? ":"
+    , buildPhase ? ":"
+    , addonInfo ? null
+    , preInstall ? ""
+    , postInstall ? ""
+    , path ? lib.getName pluginName
+    , ...
+    }:
     if lib.hasAttr "dependencies" a then
       throw "dependencies attribute is obselete. see NixOS/nixpkgs#118034" # added 2021-04-01
-    else addRtp "${rtpPath}/${path}" rtpFilePath a (stdenv.mkDerivation (a // {
-      pname = namePrefix + pluginName;
+    else
+      addRtp "${rtpPath}/${path}" rtpFilePath a (stdenv.mkDerivation (a // {
+        pname = namePrefix + pluginName;
 
-      inherit pluginName unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
+        inherit pluginName unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
 
-      installPhase = ''
-        runHook preInstall
+        installPhase = ''
+          runHook preInstall
 
-        target=$out/${rtpPath}/${path}
-        mkdir -p $out/${rtpPath}
-        cp -r . $target
-        if [ -n "$addonInfo" ]; then
-          echo "$addonInfo" > $target/addon-info.json
-        fi
+          target=$out/${rtpPath}/${path}
+          mkdir -p $out/${rtpPath}
+          cp -r . $target
+          if [ -n "$addonInfo" ]; then
+            echo "$addonInfo" > $target/addon-info.json
+          fi
 
-        runHook postInstall
-      '';
-    }));
+          runHook postInstall
+        '';
+      }));
 
-in rec {
+in
+rec {
   inherit mkTmuxPlugin;
 
   mkDerivation = throw "tmuxPlugins.mkDerivation is deprecated, use tmuxPlugins.mkTmuxPlugin instead"; # added 2021-03-14
@@ -77,13 +79,13 @@ in rec {
       homepage = "https://github.com/NHDaly/tmux-better-mouse-mode";
       description = "better mouse support for tmux";
       longDescription =
-      ''
-        Features:
+        ''
+          Features:
 
-          * Emulate mouse-support for full-screen programs like less that don't provide built in mouse support.
-          * Exit copy-mode and return to your prompt by scrolling back all the way down to the bottom.
-          * Adjust your scrolling speed.
-      '';
+            * Emulate mouse-support for full-screen programs like less that don't provide built in mouse support.
+            * Exit copy-mode and return to your prompt by scrolling back all the way down to the bottom.
+            * Adjust your scrolling speed.
+        '';
       license = lib.licenses.mit;
       platforms = lib.platforms.unix;
       maintainers = with lib.maintainers; [ chrispickard ];
@@ -124,16 +126,16 @@ in rec {
       homepage = "https://github.com/tmux-plugins/tmux-continuum";
       description = "continuous saving of tmux environment";
       longDescription =
-      ''
-        Features:
-        * continuous saving of tmux environment
-        * automatic tmux start when computer/server is turned on
-        * automatic restore when tmux is started
-
-        Together, these features enable uninterrupted tmux usage. No matter the
-        computer or server restarts, if the machine is on, tmux will be there how
-        you left it off the last time it was used.
-      '';
+        ''
+          Features:
+          * continuous saving of tmux environment
+          * automatic tmux start when computer/server is turned on
+          * automatic restore when tmux is started
+
+          Together, these features enable uninterrupted tmux usage. No matter the
+          computer or server restarts, if the machine is on, tmux will be there how
+          you left it off the last time it was used.
+        '';
       license = lib.licenses.mit;
       platforms = lib.platforms.unix;
       maintainers = with lib.maintainers; [ ronanmacf ];
@@ -225,12 +227,12 @@ in rec {
     };
     nativeBuildInputs = [ pkgs.makeWrapper ];
     postInstall = ''
-    for f in extrakto.sh open.sh tmux-extrakto.sh; do
-      wrapProgram $target/scripts/$f \
-        --prefix PATH : ${with pkgs; lib.makeBinPath (
-        [ pkgs.fzf pkgs.python3 pkgs.xclip ]
-        )}
-    done
+      for f in extrakto.sh open.sh tmux-extrakto.sh; do
+        wrapProgram $target/scripts/$f \
+          --prefix PATH : ${with pkgs; lib.makeBinPath (
+          [ pkgs.fzf pkgs.python3 pkgs.xclip ]
+          )}
+      done
 
     '';
     meta = {
@@ -524,7 +526,7 @@ in rec {
           Optional:
           * restoring vim and neovim sessions
           * restoring pane contents
-      '';
+        '';
       license = lib.licenses.mit;
       platforms = lib.platforms.unix;
       maintainers = with lib.maintainers; [ ronanmacf ];
@@ -587,6 +589,11 @@ in rec {
       rev = "8c887534d0f59cdde2aef873052d59efacdb7b2a";
       sha256 = "sha256-PGemYYjyWbHmNvEflK51PdY8oKI/1DZMU5OBjKH9DLw=";
     };
+    meta = with lib; {
+      homepage = "https://github.com/joshmedeski/t-smart-tmux-session-manager";
+      description = "Smart tmux sessions with zoxide and fzf.";
+      maintainers = with maintainers; [ x0ba ];
+    };
   };
 
   tilish = mkTmuxPlugin {
@@ -639,16 +646,16 @@ in rec {
       description = "Use fzf to manage your tmux work environment! ";
       longDescription =
         ''
-        Features:
-        * Manage sessions (attach, detach*, rename, kill*).
-        * Manage windows (switch, link, move, swap, rename, kill*).
-        * Manage panes (switch, break, join*, swap, layout, kill*, resize).
-        * Multiple selection (support for actions marked by *).
-        * Search commands and append to command prompt.
-        * Search key bindings and execute.
-        * User menu.
-        * Popup window support.
-      '';
+          Features:
+          * Manage sessions (attach, detach*, rename, kill*).
+          * Manage windows (switch, link, move, swap, rename, kill*).
+          * Manage panes (switch, break, join*, swap, layout, kill*, resize).
+          * Multiple selection (support for actions marked by *).
+          * Search commands and append to command prompt.
+          * Search key bindings and execute.
+          * User menu.
+          * Popup window support.
+        '';
       license = lib.licenses.mit;
       platforms = lib.platforms.unix;
       maintainers = with lib.maintainers; [ kyleondy ];
