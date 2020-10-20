From: "V" <v@anomalous.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixos/emacs: don't set $EDITOR directly
Date: Tue, 20 Oct 2020 08:07:43 +0000
Message-ID: <101127.patch.c36e95c63dac@nixpkgs.nixlore.dev>
In-Reply-To: <101127@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127/commits/c36e95c63dacbe6d96f213aa4d407ed763205dfa
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes duplication of functionality provided by
users.defaults.editor, and sets that instead.
---
 nixos/modules/services/editors/emacs.nix | 11 +++++------
 nixos/modules/services/editors/emacs.xml | 10 ++++------
 2 files changed, 9 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/editors/emacs.nix b/nixos/modules/services/editors/emacs.nix
index 00d9eaad9eb9..81ea70ced284 100644
--- a/nixos/modules/services/editors/emacs.nix
+++ b/nixos/modules/services/editors/emacs.nix
@@ -6,14 +6,13 @@ let
 
   cfg = config.services.emacs;
 
-  editorScript = pkgs.writeScriptBin "emacseditor" ''
-    #!${pkgs.runtimeShell}
+  editorScript = (pkgs.writeShellScriptBin "emacseditor" ''
     if [ -z "$1" ]; then
       exec ${cfg.package}/bin/emacsclient --create-frame --alternate-editor ${cfg.package}/bin/emacs
     else
       exec ${cfg.package}/bin/emacsclient --alternate-editor ${cfg.package}/bin/emacs "$@"
     fi
-  '';
+  '') // { editorCommand = "emacseditor"; };
 
   desktopApplicationFile = pkgs.writeTextFile {
     name = "emacsclient.desktop";
@@ -77,7 +76,7 @@ in
       default = false;
       description = ''
         When enabled, configures emacsclient to be the default editor
-        using the EDITOR environment variable.
+        using <option>users.defaults.editor</option>.
       '';
     };
   };
@@ -94,9 +93,9 @@ in
       };
     } // optionalAttrs cfg.enable { wantedBy = [ "default.target" ]; };
 
-    environment.systemPackages = [ cfg.package editorScript desktopApplicationFile ];
+    environment.systemPackages = [ cfg.package desktopApplicationFile ];
 
-    environment.variables.EDITOR = mkIf cfg.defaultEditor (mkOverride 900 "${editorScript}/bin/emacseditor");
+    users.defaults.editor = mkIf cfg.defaultEditor editorScript;
   };
 
   meta.doc = ./emacs.xml;
diff --git a/nixos/modules/services/editors/emacs.xml b/nixos/modules/services/editors/emacs.xml
index 302aa1ed7c48..555f97c723ae 100644
--- a/nixos/modules/services/editors/emacs.xml
+++ b/nixos/modules/services/editors/emacs.xml
@@ -423,15 +423,13 @@ emacsclient --create-frame --tty  # opens a new frame on the current terminal
    </para>
   </section>
 
-  <section xml:id="module-services-emacs-editor-variable">
-   <title>Configuring the <varname>EDITOR</varname> variable</title>
-
-<!--<title><command>emacsclient</command> as the Default Editor</title>-->
+  <section xml:id="module-services-emacs-default-editor">
+   <title><command>emacsclient</command> as the Default Editor</title>
 
    <para>
     If <xref linkend="opt-services.emacs.defaultEditor"/> is
-    <literal>true</literal>, the <varname>EDITOR</varname> variable will be set
-    to a wrapper script which launches <command>emacsclient</command>.
+    <literal>true</literal>, <option>users.defaults.editor</option> will
+    be set to a wrapper script that launches <command>emacsclient</command>.
    </para>
 
    <para>
