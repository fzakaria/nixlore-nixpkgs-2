From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: add ctags support for NixOS options
Date: Tue, 29 Aug 2023 07:30:05 +0000
Message-ID: <252091.patch.c370743fc5e5@nixpkgs.nixlore.dev>
In-Reply-To: <252091@nixpkgs.nixlore.dev>
References: <252091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252091/commits/c370743fc5e5307c59a538619d470cdcab0082b0
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is rather a strawman of a PR to try to figure out the best spot to
put this code and the documentation of how to use it. I don't really
know.

Sample content:
```
!_TAG_FILE_SORTED	1	1
!_TAG_FILE_ENCODING	utf-8	1
_module.args	/home/jade/dev/nixpkgs/lib/modules.nix	122
_module.check	/home/jade/dev/nixpkgs/lib/modules.nix	186
_module.freeformType	/home/jade/dev/nixpkgs/lib/modules.nix	193
_module.specialArgs	/home/jade/dev/nixpkgs/lib/modules.nix	209
appstream.enable	/home/jade/dev/nixpkgs/nixos/modules/config/appstream.nix	6
assertions	/home/jade/dev/nixpkgs/nixos/modules/misc/assertions.nix	9
boot.binfmt.emulatedSystems	/home/jade/dev/nixpkgs/nixos/modules/system/boot/binfmt.nix	272
```

Sample usage (can be used in parallel with `nix-doc tags`):
```
nix build -f nixos/release.nix optionsCtags -o opts-tags
(in vim): :set tags+=opts-tags
          :tj boot.binfmt.emulatedSystems
```

This PR depends on and contains #249243. Marked as draft till that's
worked out. This PR pair replaces #208173.
---
 nixos/lib/ctags.nix                  | 28 ++++++++++++++++++++++++++++
 nixos/modules/misc/documentation.nix |  5 +++++
 nixos/release.nix                    |  1 +
 3 files changed, 34 insertions(+)
 create mode 100644 nixos/lib/ctags.nix

diff --git a/nixos/lib/ctags.nix b/nixos/lib/ctags.nix
new file mode 100644
index 0000000000000..e37b702465580
--- /dev/null
+++ b/nixos/lib/ctags.nix
@@ -0,0 +1,28 @@
+# Implementation of ctags(1) compatible tags file for NixOS options
+{ lib, options }:
+with lib;
+let
+  locationToTagLine = name: loc:
+    let line = if loc ? line && loc.line != null then loc.line else 1;
+    in
+    if loc != null then
+      "${name}\t${loc.file}\t${toString line}"
+    else "";
+
+  toTags = acc0: struct: (foldl'
+    (acc: name:
+      let item = struct.${name}; in
+      if item ? _type && item._type == "option" then
+        acc ++ map (locationToTagLine (toString item)) item.declarationPositions
+      else toTags acc item
+    )
+    acc0
+    (attrNames struct));
+
+  # see vim help tags-file-format for details
+  header = ''
+    !_TAG_FILE_SORTED''\t1''\t1
+    !_TAG_FILE_ENCODING''\tutf-8''\t1
+  '';
+in
+header + concatStringsSep "\n" (sort lessThan (toTags [ ] options)) + "\n"
diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
index f3e698468e642..c48ee2cc0f837 100644
--- a/nixos/modules/misc/documentation.nix
+++ b/nixos/modules/misc/documentation.nix
@@ -151,6 +151,10 @@ let
       ];
     };
 
+    options-ctags = import ../../lib/ctags.nix {
+      inherit lib options;
+    };
+
 in
 
 {
@@ -348,6 +352,7 @@ in
 
     (mkIf cfg.nixos.enable {
       system.build.manual = manual;
+      system.build.optionsCtags.vim = pkgs.writeTextFile { name = "options-tags"; text = options-ctags; };
 
       environment.systemPackages = []
         ++ optional cfg.man.enable manual.nixos-configuration-reference-manpage
diff --git a/nixos/release.nix b/nixos/release.nix
index 2acc5ade7848b..6f8c1ceab467b 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -148,6 +148,7 @@ in rec {
   manualEpub = (buildFromConfig ({ ... }: { }) (config: config.system.build.manual.manualEpub));
   nixos-configuration-reference-manpage = buildFromConfig ({ ... }: { }) (config: config.system.build.manual.nixos-configuration-reference-manpage);
   options = (buildFromConfig ({ ... }: { }) (config: config.system.build.manual.optionsJSON)).x86_64-linux;
+  optionsCtagsVim = (buildFromConfig ({ ... }: { }) (config: config.system.build.optionsCtags.vim)).x86_64-linux;
 
 
   # Build the initial ramdisk so Hydra can keep track of its size over time.
