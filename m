From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers/scripts/changed-option-docs.nix: init
Date: Tue, 28 Jun 2022 16:08:15 +0000
Message-ID: <179457.patch.b0216c677db6@nixpkgs.nixlore.dev>
In-Reply-To: <179457@nixpkgs.nixlore.dev>
References: <179457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179457/commits/b0216c677db630c939fd9cac6c79258cb36cb261
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/changed-option-docs.nix | 117 ++++++++++++++++++++
 nixos/lib/make-options-doc/default.nix      |   4 +-
 2 files changed, 120 insertions(+), 1 deletion(-)
 create mode 100644 maintainers/scripts/changed-option-docs.nix

diff --git a/maintainers/scripts/changed-option-docs.nix b/maintainers/scripts/changed-option-docs.nix
new file mode 100644
index 000000000000..9ae651e89408
--- /dev/null
+++ b/maintainers/scripts/changed-option-docs.nix
@@ -0,0 +1,117 @@
+/*
+  Renders only changed NixOS options.
+
+  Caveats:
+
+    - Does not allow the testing of local links to the manual or other options.
+    - It may prioritize speed over correctness. If you want to a guaranteed
+      100% correct PR, you should always do a full build of the manual, but we
+      believe that a fast check has a right to exist. Any semi-structural
+      issues that do arise can be fixed.
+    - Only works for NixOS system options, not test options or Nixpkgs config options.
+
+  Example usage:
+
+    # since ref
+    nix-build ./maintainers/scripts/changed-option-docs.nix --argstr baseRef upstream/master
+
+    # open browser
+    xdg-open result/index.html
+
+    # since commit sha
+    nix-build ./maintainers/scripts/changed-option-docs.nix --argstr baseRef a509e0fcb5
+
+    # since last two commits
+    nix-build ./maintainers/scripts/changed-option-docs.nix --argstr baseRef $(git show HEAD~2 --format=%H)
+
+ */
+
+args@
+{ baseRef ? "upstream/master"
+, base ? builtins.fetchGit { url = toString ../..; ref = baseRef; }
+, system ? builtins.currentSystem
+, lib ? import ../../lib
+, pkgs ? import ../.. { inherit system; overlays = []; config = {}; }
+}:
+
+let
+  getOpts = nixpkgs:
+    let release = import (nixpkgs + "/nixos/release.nix") { hydraJob = drv: drv; };
+    in release.manual.${system}.optionsDoc.optionsNix;
+  currentOpts = getOpts ../..;
+  baseOpts = getOpts base;
+  isNew = name: newValue: !baseOpts?${name} || baseOpts.${name} != currentOpts.${name};
+  newOpts = lib.filterAttrs isNew currentOpts;
+
+  newOptionsDoc = pkgs.nixosOptionsDoc {
+    optionsNix = newOpts;
+    inherit lib pkgs;
+    options = throw "changed-option-docs: options should be unused";
+  };
+
+  # FIXME: copied from nixos/doc/manual/default.nix
+  toc = builtins.toFile "toc.xml"
+    ''
+      <toc role="chunk-toc">
+        <d:tocentry xmlns:d="http://docbook.org/ns/docbook" linkend="book-nixos-manual"><?dbhtml filename="index.html"?>
+          <d:tocentry linkend="ch-options"><?dbhtml filename="options.html"?></d:tocentry>
+          <d:tocentry linkend="ch-release-notes"><?dbhtml filename="release-notes.html"?></d:tocentry>
+        </d:tocentry>
+      </toc>
+    '';
+
+  # FIXME: copied from nixos/doc/manual/default.nix
+  manualXsltprocOptions = toString [
+    "--param section.autolabel 1"
+    "--param section.label.includes.component.label 1"
+    "--stringparam html.stylesheet 'style.css overrides.css highlightjs/mono-blue.css'"
+    "--stringparam html.script './highlightjs/highlight.pack.js ./highlightjs/loader.js'"
+    "--param xref.with.number.and.title 1"
+    "--param toc.section.depth 0"
+    "--param generate.consistent.ids 1"
+    "--stringparam admon.style ''"
+    "--stringparam callout.graphics.extension .svg"
+    "--stringparam current.docid manual"
+    "--param chunk.section.depth 0"
+    "--param chunk.first.sections 1"
+    "--param use.id.as.filename 1"
+    "--stringparam chunk.toc ${toc}"
+  ];
+
+  # TODO: refactor the NixOS documentation build so that the options part is
+  #       rendered in a separate derivation, that we can invoke here.
+  #       Such a split build will have to defer link checks until the manual
+  #       is combined.
+  docbookHtml = pkgs.runCommand "new-options" {
+    optionsDb = newOptionsDoc.optionsDocBook;
+    nativeBuildInputs = [ pkgs.libxslt.bin ];
+  } ''
+    dst=$out
+    mkdir -p $dst
+    # FIXME    --stringparam target.database.document "$olinkDB}/olinkdb.xml" \
+    xsltproc \
+        ${manualXsltprocOptions} \
+        --stringparam id.warnings "1" \
+        --stringparam target.database.document "olinkdb.xml" \
+        --nonet --output index.html.part \
+        ${pkgs.docbook_xsl_ns}/xml/xsl/docbook/xhtml/chunktoc.xsl \
+        $optionsDb
+
+    cp $optionsDb $dst/options-docbook.xml
+
+    # FIXME: copied from nixos/doc/manual/default.nix
+    cp ${../../doc/style.css} $dst/style.css
+    cp ${../../doc/overrides.css} $dst/overrides.css
+    cp -r ${pkgs.documentation-highlighter} $dst/highlightjs
+    { echo '<html><head><title>Added or Modified Options</title>'
+      echo '<link href="style.css" rel="stylesheet" type="text/css"/>'
+      echo '<link href="overrides.css" rel="stylesheet" type="text/css"/>'
+      echo '</head><body>'
+      cat index.html.part | sed -e 's/<?xml[^?]*?>//'
+      echo '</body></html>'
+    } >$dst/index.html
+  '';
+
+in
+  # newOptionsDoc.optionsDocBook
+  docbookHtml
diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
index 6649fc41d41a..ab10cedacec9 100644
--- a/nixos/lib/make-options-doc/default.nix
+++ b/nixos/lib/make-options-doc/default.nix
@@ -16,6 +16,7 @@
     }
 
 */
+args@
 { pkgs
 , lib
 , options
@@ -34,6 +35,7 @@
 # instead of printing warnings for eg options with missing descriptions (which may be lost
 # by nix build unless -L is given), emit errors instead and fail the build
 , warningsAreErrors ? true
+, optionsNix ? null
 }:
 
 let
@@ -97,7 +99,7 @@ let
         '';
     in "<itemizedlist>${lib.concatStringsSep "\n" (map (p: describe (unpack p)) packages)}</itemizedlist>";
 
-  optionsNix = builtins.listToAttrs (map (o: { name = o.name; value = removeAttrs o ["name" "visible" "internal"]; }) optionsList);
+  optionsNix = args.optionsNix or (builtins.listToAttrs (map (o: { name = o.name; value = removeAttrs o ["name" "visible" "internal"]; }) optionsList));
 
 in rec {
   inherit optionsNix;
