From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packDir still can't build with 2 variations of the same plugin
Date: Sat, 15 Oct 2022 17:51:25 +0000
Message-ID: <196145.c1279793279@nixpkgs.nixlore.dev>
In-Reply-To: <196145@nixpkgs.nixlore.dev>
References: <196145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196145#issuecomment-1279793279
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For posterity I tried to use stow but it complains about linking files from different folders. symlink kinda has a similar issue.
```
--- a/pkgs/applications/editors/vim/plugins/vim-utils.nix
+++ b/pkgs/applications/editors/vim/plugins/vim-utils.nix
@@ -6,6 +6,7 @@
 , python3
 , callPackage, makeSetupHook
 , linkFarm
+, stow
 }:
 
 /*
@@ -167,8 +168,25 @@ let
   rtpPath = ".";
 
   vimFarm = prefix: name: drvs:
-    let mkEntryFromDrv = drv: { name = "${prefix}/${lib.getName drv}"; path = drv; };
-    in linkFarm name (map mkEntryFromDrv drvs);
+  let
+      mkEntryFromDrv = drv: { name = "${prefix}/${drv.pname}"; path = drv; };
+      entries = (map mkEntryFromDrv drvs);
+    in
+      # symlinkJoin { inherit name; paths = drvs; };
+      runCommand name { preferLocalBuild = true; allowSubstitutes = false; }
+    ''mkdir -p $out
+      cd $out
+      set -x
+
+      ${lib.concatMapStrings (x: builtins.trace (lib.escapeShellArg x.name) ''
+          mkdir -p "${lib.escapeShellArg x.name}"
+          # ${lib.escapeShellArg "${x.path}"}
+          # ls -l $out/${lib.escapeShellArg x.name}
+          ${stow}/bin/stow -d /nix/store  -t "$out/${lib.escapeShellArg x.name}" $(basename ${x.path}) --verbose
+      '') entries}
+    '';
+
+      # linkFarm name (map mkEntryFromDrv drvs);
```

I dont see any good solution here. The sanest thing I can think of is to disadvise the usage of
```
      plugin = (nvim-treesitter.withPlugins (
          plugins: with plugins; [
            tree-sitter-bash
            tree-sitter-c
          ]
        ));
```
and find another way of collecting the grammars in makeNeovimConfig. See also https://github.com/NixOS/nixpkgs/issues/172538 and https://github.com/NixOS/nixpkgs/issues/189838 ?!
