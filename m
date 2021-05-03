From: "Shamrock Lee" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] vscode-registry-commons: init
Date: Mon, 03 May 2021 09:39:39 +0000
Message-ID: <121583.patch.2ac1948ff822@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583/commits/2ac1948ff822d16a30fd909dd471bd30336f840b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*   registry-lib: init
*   mkExtensionGeneral: init
*   modifiers: init
---
 .../extension-registries/commons/default.nix  |  10 +
 .../commons/make-extension-general.nix        |  46 +++
 .../commons/modifiers/build.nix               |  52 +++
 .../commons/modifiers/cookrefs.nix            |  47 +++
 .../commons/modifiers/default.nix             |   8 +
 .../commons/modifiers/urls2vsix.nix           |  31 ++
 .../commons/registry-lib.nix                  | 333 ++++++++++++++++++
 .../commons/unpack-vsix-hook/default.nix      |   6 +
 .../unpack-vsix-hook/unpack-vsix-hook.sh      |   5 +
 pkgs/top-level/all-packages.nix               |   2 +
 10 files changed, 540 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extension-registries/commons/default.nix
 create mode 100644 pkgs/applications/editors/vscode/extension-registries/commons/make-extension-general.nix
 create mode 100644 pkgs/applications/editors/vscode/extension-registries/commons/modifiers/build.nix
 create mode 100644 pkgs/applications/editors/vscode/extension-registries/commons/modifiers/cookrefs.nix
 create mode 100644 pkgs/applications/editors/vscode/extension-registries/commons/modifiers/default.nix
 create mode 100644 pkgs/applications/editors/vscode/extension-registries/commons/modifiers/urls2vsix.nix
 create mode 100644 pkgs/applications/editors/vscode/extension-registries/commons/registry-lib.nix
 create mode 100644 pkgs/applications/editors/vscode/extension-registries/commons/unpack-vsix-hook/default.nix
 create mode 100644 pkgs/applications/editors/vscode/extension-registries/commons/unpack-vsix-hook/unpack-vsix-hook.sh

diff --git a/pkgs/applications/editors/vscode/extension-registries/commons/default.nix b/pkgs/applications/editors/vscode/extension-registries/commons/default.nix
new file mode 100644
index 000000000000..7eb7920c7bc1
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extension-registries/commons/default.nix
@@ -0,0 +1,10 @@
+{ lib, callPackage }:
+{
+  registry-lib = import ./registry-lib.nix { inherit lib; };
+
+  unpackVsixHook = callPackage ./unpack-vsix-hook { };
+
+  mkExtensionGeneral = callPackage ./make-extension-general.nix { };
+
+  modifiers = callPackage ./modifiers { };
+}
diff --git a/pkgs/applications/editors/vscode/extension-registries/commons/make-extension-general.nix b/pkgs/applications/editors/vscode/extension-registries/commons/make-extension-general.nix
new file mode 100644
index 000000000000..7314a4d93c14
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extension-registries/commons/make-extension-general.nix
@@ -0,0 +1,46 @@
+{ callPackage }:
+{ registryRef, vsix, meta ? { } }:
+callPackage
+  (a@{ stdenv
+   , unzip
+   , vscode-registry-commons
+   , registryRef
+   , vsix
+   , meta ? { }
+   , configurePhase ? ":"
+   , buildPhase ? ":"
+   , dontPatchELF ? true
+   , dontStrip ? true
+   , nativeBuildInputs ? [ ]
+   , ...
+   }:
+    stdenv.mkDerivation ((removeAttrs a [ "stdenv" "unzip" "vscode-registry-commons" "registryRef" "vsix" ]) // {
+      pname = "vscode-extension-${registryRef.publisher}-${registryRef.name}";
+      inherit (registryRef) version;
+
+      inherit configurePhase buildPhase dontPatchELF dontStrip;
+
+      passthru = {
+        extensionPublisher = registryRef.publisher;
+        extensionName = registryRef.name;
+        inherit vsix;
+      };
+
+      src = vsix;
+
+      nativeBuildInputs = [ unzip vscode-registry-commons.unpackVsixHook ];
+
+      installPrefix = "share/vscode/extensions/${registryRef.publisher}.${registryRef.name}";
+
+      installPhase = ''
+
+    runHook preInstall
+
+    mkdir -p "$out/$installPrefix"
+    find . -mindepth 1 -maxdepth 1 | xargs -d'\n' mv -t "$out/$installPrefix/"
+
+    runHook postInstall
+    '';
+
+    }))
+{ inherit registryRef vsix meta; }
diff --git a/pkgs/applications/editors/vscode/extension-registries/commons/modifiers/build.nix b/pkgs/applications/editors/vscode/extension-registries/commons/modifiers/build.nix
new file mode 100644
index 000000000000..b9ab5c3a3caa
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extension-registries/commons/modifiers/build.nix
@@ -0,0 +1,52 @@
+{ lib, fetchurl, vscode-registry-commons }:
+
+/* Provide the build result
+
+  Order-independent
+
+  Main outputs
+  - extensions
+  - mkExtensionFromRef
+
+  Main inputs
+  - registry-reference-attrs
+  - meta-attrs ? { }
+  - vsix-attrs
+  - make-extension-attrs ? { }
+*/
+
+with vscode-registry-commons.registry-lib;
+
+final: prev:
+
+{
+
+  meta-attrs = prev.meta-attrs or { };
+
+  make-extension-attrs = prev.make-extension-attrs or { };
+
+  registryRefAttrnames = uniquelyUnionLists (prev.registryRefAttrnames or [ ]) [ "name" "publisher" "version" ];
+
+  inherit (vscode-registry-commons) mkExtensionGeneral;
+
+  mkExtensionFromRefSimple = registryRef:
+    let
+      builder =
+        if (lib.hasAttrByPath [ (escapeAttrPrefix registryRef.publisher) (escapeAttrPrefix registryRef.name) ] final.make-extension-attrs)
+        then final.make-extension-attrs."${escapeAttrPrefix registryRef.publisher}"."${escapeAttrPrefix registryRef.name}"
+        else final.mkExtensionGeneral;
+    in
+    builder {
+      inherit registryRef;
+      vsix = final.vsix-attrs."${escapeAttrPrefix registryRef.publisher}".${escapeAttrPrefix registryRef.name};
+      meta = final.meta-attrs."${escapeAttrPrefix registryRef.publisher}"."${escapeAttrPrefix registryRef.name}";
+    };
+
+  extensions = recurseIntoExtensionAttrs (mapRegistryRefAttrs final.mkExtensionFromRefSimple final.registry-reference-attrs);
+
+  mkExtensionFromRef = registryRef: (
+    final.mkExtensionFromRefSimple
+      (lib.getAttrs final.registryRefAttrnames registryRef)
+  ).override
+    (removeAttrs final.registryRefAttrnames registryRef);
+}
diff --git a/pkgs/applications/editors/vscode/extension-registries/commons/modifiers/cookrefs.nix b/pkgs/applications/editors/vscode/extension-registries/commons/modifiers/cookrefs.nix
new file mode 100644
index 000000000000..12c014b91828
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extension-registries/commons/modifiers/cookrefs.nix
@@ -0,0 +1,47 @@
+{ lib
+, vscode-registry-commons
+}:
+
+/*
+  Turn the fetched registry reference data
+  to registry-reference-attrs and meta-attrs-fetched.
+
+  Order-independent
+
+  Main inputs:
+  - registry-reference-attrs-fetched
+
+  Main outputs:
+  - registry-reference-attrs
+  - meta-attrs-fetched
+*/
+
+with vscode-registry-commons.registry-lib;
+
+let
+  getLicenseFromSpdxId = licstr:
+    lib.getLicenseFromSpdxId' licstr (
+      if lib.toUpper licstr == "UNLICENSED"
+      then lib.licenses.unfree
+      else null
+    );
+in
+final: prev:
+
+{
+  registry-reference-attrs = (mapRegistryRefAttrs (lib.getAttrs final.registryRefAttrnames)
+    final.registry-reference-attrs-fetched);
+
+  meta-attrs-fetched = mapRegistryRefAttrs
+    (ref:
+      (getExistingAttrs [ "description" "homepage" ] ref)
+      // (
+        let
+          license = getLicenseFromSpdxId ref.license-raw;
+        in
+        lib.optionalAttrs (builtins.hasAttr "license-raw" ref && license != null) {
+          inherit license;
+        }
+      ))
+    final.registry-reference-attrs-fetched;
+}
diff --git a/pkgs/applications/editors/vscode/extension-registries/commons/modifiers/default.nix b/pkgs/applications/editors/vscode/extension-registries/commons/modifiers/default.nix
new file mode 100644
index 000000000000..a5740e663c47
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extension-registries/commons/modifiers/default.nix
@@ -0,0 +1,8 @@
+{ lib, callPackage }:
+{
+  build = callPackage ./build.nix { };
+
+  urls2vsix = callPackage ./urls2vsix.nix { };
+
+  cookrefs = callPackage ./cookrefs.nix { };
+}
diff --git a/pkgs/applications/editors/vscode/extension-registries/commons/modifiers/urls2vsix.nix b/pkgs/applications/editors/vscode/extension-registries/commons/modifiers/urls2vsix.nix
new file mode 100644
index 000000000000..2ccfa1ef1d71
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extension-registries/commons/modifiers/urls2vsix.nix
@@ -0,0 +1,31 @@
+{ lib, vscode-registry-commons, fetchurl }:
+
+/* Map urls-attrs to vsix-attrs
+
+  Order-independent
+
+  Main outputs
+  - vsix-attrs
+
+  Main inputs
+  - registry-reference-attrs
+  - urls-attrs
+*/
+
+final: prev:
+
+with vscode-registry-commons.registry-lib;
+
+{
+  registryRefAttrnames = uniquelyUnionLists (prev.registryRefAttrnames or [ ]) [ "name" "publisher" "version" "sha256" ];
+
+  vsix-attrs = mapRegistryRefAttrs
+    (ref:
+      fetchurl {
+        name = "${ref.publisher}.${ref.name}-${ref.version}.vsix";
+        urls = final.urls-attrs.${escapeAttrPrefix ref.publisher}.${escapeAttrPrefix ref.name};
+        inherit (ref) sha256;
+      }
+    )
+    final.registry-reference-attrs;
+}
diff --git a/pkgs/applications/editors/vscode/extension-registries/commons/registry-lib.nix b/pkgs/applications/editors/vscode/extension-registries/commons/registry-lib.nix
new file mode 100644
index 000000000000..cf9c3704e0f7
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extension-registries/commons/registry-lib.nix
@@ -0,0 +1,333 @@
+{ lib }:
+
+let
+
+  /* Escape a string begins with a number, a hyphen or an underscore
+    by adding a leading underscore
+    to be used as an attribute name.
+
+    Type:
+    escapeAttrPrefix :: string -> string
+
+    Example:
+    escapeAttrPrefix "4ops"
+    => "_4ops"
+    escapeAttrPrefix "bbenoist"
+    => "bbenoist"
+  */
+  escapeAttrPrefix = attrname:
+    if (builtins.match "[0-9_\\-].*" attrname != null) then
+      "_" + attrname
+    else
+      attrname;
+
+  /* Unescape an attribute name
+    escaped with `escapeAttrPrefix`.
+
+    Type:
+    unescapeAttrPrefix :: string -> string
+
+    Example:
+    unescapeAttrPrefix "_4ops"
+    => "4ops"
+    unescapeAttrPrefix "bbenoist"
+    => "bbenoist"
+  */
+  unescapeAttrPrefix = attrname:
+    if (builtins.match "_.*" attrname != null) then
+      builtins.substring 1 ((builtins.stringLength attrname) - 1) attrname
+    else
+      attrname;
+
+  /* Map an extension attribute set
+    (an attribute set with structure
+    `{ bbenoist = { Nix = foo; ... }; ... }`)
+    to another attribute set of the same structure.
+    The attribute set for extension derivations (`myregistry.extension`)
+    may be polluted by `lib.recurseIntoAttrs`
+    and should not be mapped against directly.
+    In this case, use mapRegistryRefAttrs or iterateRegistryRefAttrs instead.
+
+    Type:
+    mapRegistryRefAttrs :: ( str -> str -> Any -> Any ) -> AttrSet -> AttrSet
+
+    Example:
+    mapRegistryRefAttrs mapFunction { bbenoist = { Nix = foo; }; }
+    => { bbenoist = { Nix = mapFunction "bbenoist" "Nix" foo; } } }
+  */
+  mapExtensionAttrs = (mapFunction:
+    lib.mapAttrs (publisher_:
+      lib.mapAttrs (name_:
+        mapFunction (unescapeAttrPrefix publisher_) (unescapeAttrPrefix name_)
+      )
+    )
+  );
+
+  /* Map the registry reference attribute set
+    (an attribute set with structure
+    `{ bbenoist = { Nix = { publisher = "bbenoist" ; name = "Nix"; ... }; ... }; ... }`)
+    to another attribute set of the same structure
+
+    Type:
+    mapRegistryRefAttrs :: ( { publisher :: string, name :: string, ... } -> Any ) -> AttrSet -> AttrSet
+
+    Example:
+    mapRegistryRefAttrs mapFunction { bbenoist = { Nix = { publisher = "bbenoist"; "name" = "Nix"; }; }; }
+    => { bbenoist = { Nix = mapFunction { publisher = "bbenoist"; name = "Nix"; } } }
+    mapRegistryRefAttrs mapFunction { bbenoist = { Nix = foo; }; }
+    => { bbenoist = { Nix = mapFunction foo; } }
+  */
+  mapRegistryRefAttrs = (mapFunction:
+    lib.mapAttrs (publisher_:
+      lib.mapAttrs (name_:
+        mapFunction
+      )
+    )
+  );
+
+  /* Iterate over the registry reference attribute set
+    Operations to `myregistry.extensions`
+    should reference `myregistry.registry-reference-attrs`,
+    since the former may be polluted by `lib.recurseIntoAttrs`.
+
+    Type:
+    iterateRegistryRefAttrs :: ( { publisher :: string, name :: string, ... } -> a -> a ) -> AttrSet -> a
+
+    Example:
+    iterateRegistryRefAttrs iterFunction { bbenoist = { Doxygen = { publisher = "bbenoist"; name = "Doxygen"; }; Nix = { publisher = "bbenoist"; name = "Nix"; }; }; } foo
+    => iterFunction { publisher = "bbenoist"; name = "Nix"; } (iterFunction { publisher = "bbenoist"; name = "Doxygen"; } foo)
+  */
+  iterateRegistryRefAttrs = iterFunction: registry-reference-attrs: extension-attrs:
+    builtins.foldl'
+      (prev-prev-attrs: publisher_:
+        builtins.foldl'
+          (prev-attrs: name_:
+            iterFunction registry-reference-attrs.${publisher_}.${name_} prev-attrs
+          )
+          prev-prev-attrs
+          (builtins.attrNames registry-reference-attrs.${publisher_})
+      )
+      extension-attrs
+      (builtins.attrNames registry-reference-attrs);
+
+
+  /* Add an object myobject into an attribute set attrset
+    as `attrset.mypublisher.myname.myobject`
+
+    Type:
+    addExtensionIntoAttrs :: ( a -> a -> a ) AttrSet  -> string -> string-> a -> AttrSet
+
+    Example:
+    addExtensionIntoAttrs (a: b: b) { bbenoist = { Nix = foo; }; } "bbenoist" "Doxygen" bar
+    => { bbenoist = { Doxygen = bar; Nix = foo; }; }
+  */
+  addExtensionIntoAttrs =
+    (mergeFunction: extension-attrs: publisher: name: extension:
+      let
+        publisher_ = escapeAttrPrefix publisher;
+        name_ = escapeAttrPrefix name;
+      in
+      extension-attrs // {
+        "${publisher_}" =
+          if builtins.hasAttr publisher_ extension-attrs then
+            extension-attrs.${publisher_} // {
+              "${name_}" =
+                if builtins.hasAttr name_ extension-attrs.${publisher_} then
+                  mergeFunction extension-attrs.${publisher_}.${name_} extension
+                else
+                  extension;
+            }
+          else {
+            "${name_}" = extension;
+          };
+      });
+
+  /* Add a registry reference into the registry reference attrset
+    as `registry-reference-attrs."${escapeAttrPrefix publisher}"."${escapeAttrPrefix name}"`
+
+    Type:
+    addExtensionIntoAttrs :: AttrSet -> { publisher :: string, name :: string, ... } -> AttrSet
+
+    Example:
+    addRegistryRefIntoAttrs { bbenoist = { Nix = { publisher = "bbenoist"; name = "Nix"; }; }; } { publisher = "bbenoist"; name = "Doxygen"; }
+    => { bbenoist = { Doxygen = { publisher = "bbenoist"; name = "Doxygen"; }; Nix = { publisher = "bbenoist"; name = "Nix"; }; }; }
+  */
+  addRegistryRefIntoAttrs = registry-reference-attrs: registry-reference:
+    (addExtensionIntoAttrs (a: b: b)
+      registry-reference-attrs
+      registry-reference.publisher
+      registry-reference.name
+      registry-reference);
+
+  /* Loop through a list of registry reference and
+    add all the elements into the given registry reference attrset.
+
+    Type:
+    foldRegistryRefList :: AttrSet -> [ { publisher :: string, name :: string, ... } ] -> AttrSet
+
+    Example:
+    foldRegistryRefList { bbenoist = { Nix = { publisher = "bbenoist"; name = "Nix"; }; }; } [ { publisher = "bbenoist"; name = "Doxygen"; } ]
+    => { bbenoist = { Doxygen = { publisher = "bbenoist"; name = "Doxygen"; }; Nix = { publisher = "bbenoist"; name = "Nix"; }; }; }
+  */
+  foldRegistryRefList = registry-reference-attrs: registry-reference-list:
+    builtins.foldl' addRegistryRefIntoAttrs registry-reference-attrs
+      registry-reference-list;
+
+  /*
+    Convert a list of registry references to the corresponding attribute set.
+
+    Type:
+    registryRefListToAttrs :: [ { publisher :: string, name :: string, ... } ] -> AttrSet
+
+    Example:
+    registryRefListToAttrs [ { publisher = "bbenoist"; name = "Doxygen"; }, { publisher = "bbenoist"; name = "Nix"; } ]
+    => { bbenoist = { Doxygen = { publisher = "bbenoist"; name = "Doxygen"; }; Nix = { publisher = "bbenoist"; name = "Nix"; }; }; }
+  */
+  registryRefListToAttrs = registry-reference-list:
+    foldRegistryRefList { } registry-reference-list;
+
+  /*
+    Merge two extension attributes with a merge function.
+
+    Type: mergeExtensionAttrsWith :: ( Any -> Any -> Any ) -> AttrSet -> AttrSet
+
+    Example:
+    mergeExtensionAttrsWith (a: b: b) { bbenoist = { Doxygen = alpha; Nix = beta; }; } { bbenoist = { Nix = gamma; vagrant = delta; }; }
+    => { bbenoist = { Doxygen = alpha; Nix = gamma; vagrant = delta; }; }
+  */
+  mergeExtensionAttrsWith = (mergeFunction: extension-attrs1: extension-attrs2:
+    builtins.foldl'
+      (extension-attrs: publisher_:
+        extension-attrs // {
+          "${publisher_}" =
+            if
+              (builtins.hasAttr publisher_ extension-attrs)
+              && (builtins.isAttrs extension-attrs.${publisher_})
+            then
+              builtins.foldl'
+                (name_: extension-subattrs:
+                  extension-subattrs // {
+                    "${name_}" =
+                      if builtins.hasAttr name_ extension-subattrs then
+                        mergeFunction extension-subattrs.${name_}
+                          extension-attrs2.${publisher_}.${name_}
+                      else
+                        extension-attrs2.${publisher_}.${name_};
+                  })
+                extension-attrs.${publisher_}
+                (builtins.attrNames extension-attrs2.${publisher_})
+            else
+              extension-attrs2.${publisher_};
+        })
+      extension-attrs1
+      (builtins.attrNames extension-attrs2));
+
+  /* Apply `recurseIntoAttrs` to
+     every publishers and their extension attributes
+     in an extension attribute set.
+
+     Type:
+     recurseIntoExtensionSubattrs :: AttrSet -> AttrSet
+
+     Example:
+     myregistry.override = { overlays = [
+       (final: prev: {
+         extensions = recurseIntoExtensionSubattrs prev.extensions;
+       })
+     ]
+  */
+  recurseIntoExtensionSubattrs = lib.mapAttrs (publisher: subattrs:
+    if builtins.isAttrs subattrs
+    then lib.recurseIntoAttrs subattrs else subattrs
+  );
+
+  /* Apply `recurseIntoAttrs`
+     to an extension attribute set.
+
+     Type:
+     recurseIntoExtensionAttrs :: AttrSet -> AttrSet
+
+     Example:
+     myregistry.override = { overlays = [
+       (final: prev: {
+         extensions = recurseIntoExtensionAttrs prev.extensions;
+       })
+     ]
+  */
+  recurseIntoExtensionAttrs = extension-attrs:
+    lib.recurseIntoAttrs (recurseIntoExtensionSubattrs extension-attrs);
+
+  /* Apply `dontRecurseIntoAttrs` to
+     every publishers and their extension attributes
+     in an extension attribute set.
+
+     Type:
+     dontRecurseIntoExtensionSubattrs :: AttrSet -> AttrSet
+
+     Example:
+     myregistry.override = { overlays = [
+       (final: prev: {
+         extensions = dontRecurseIntoExtensionSubattrs prev.extensions;
+       })
+     ]
+  */
+  dontRecurseIntoExtensionSubattrs = lib.mapAttrs (publisher: subattrs:
+    if builtins.isAttrs subattrs
+    then lib.dontRecurseIntoAttrs subattrs else subattrs
+  );
+
+  /* Apply `dontRecurseIntoAttrs`
+     to an extension attribute set.
+
+     Type:
+     dontRecurseIntoExtensionAttrs :: AttrSet -> AttrSet
+
+     Example:
+     myregistry.override = { overlays = [
+       (final: prev: {
+         extensions = dontRecurseIntoExtensionAttrs prev.extensions;
+       })
+     ]
+  */
+  dontRecurseIntoExtensionAttrs = extension-attrs:
+    lib.dontRecurseIntoAttrs (dontRecurseIntoExtensionSubattrs extension-attrs);
+
+  /* Return a sorted lists containing elements in both lists with duplication removed.
+
+     Type:
+     uniquelyUnionLists :: [ a ] -> [ a ] -> [ a ];
+
+     Example:
+     uniquelyUnionLists [ 2 4 ] [ 1 3 2 ]
+     => [ 1 2 3 4 ]
+  */
+  uniquelyUnionLists = La: Lb:
+    lib.unique (builtins.sort (a: b: a < b) (La ++ Lb));
+
+  /* Like `lib.getAttrs`, but returns only the existing attributes
+     when some are missing,
+     instead of throwing an error.
+     TODO: Make it into `lib/attrsets.nix`
+  */
+  getExistingAttrs = lib.getExistingAttrs or (attrnames: attrs:
+    builtins.foldl'
+      (oldAttrs: name:
+        if (builtins.hasAttr name attrs) then
+          oldAttrs // { "${name}" = attrs.${name}; }
+        else
+          oldAttrs)
+      { }
+      attrnames);
+
+in
+{
+  inherit
+    escapeAttrPrefix unescapeAttrPrefix
+    mapExtensionAttrs mapRegistryRefAttrs iterateRegistryRefAttrs
+    addExtensionIntoAttrs addRegistryRefIntoAttrs foldRegistryRefList
+    registryRefListToAttrs mergeExtensionAttrsWith
+    recurseIntoExtensionSubattrs recurseIntoExtensionAttrs
+    dontRecurseIntoExtensionSubattrs dontRecurseIntoExtensionAttrs
+    uniquelyUnionLists
+    getExistingAttrs;
+}
diff --git a/pkgs/applications/editors/vscode/extension-registries/commons/unpack-vsix-hook/default.nix b/pkgs/applications/editors/vscode/extension-registries/commons/unpack-vsix-hook/default.nix
new file mode 100644
index 000000000000..4c2cc7f0d48f
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extension-registries/commons/unpack-vsix-hook/default.nix
@@ -0,0 +1,6 @@
+{ makeSetupHook, unzip }:
+makeSetupHook
+{
+  name = "unpackVsixHook";
+  deps = [ unzip ];
+} ./unpack-vsix-hook.sh
diff --git a/pkgs/applications/editors/vscode/extension-registries/commons/unpack-vsix-hook/unpack-vsix-hook.sh b/pkgs/applications/editors/vscode/extension-registries/commons/unpack-vsix-hook/unpack-vsix-hook.sh
new file mode 100644
index 000000000000..0167c44a0dd0
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extension-registries/commons/unpack-vsix-hook/unpack-vsix-hook.sh
@@ -0,0 +1,5 @@
+unpackCmdHooks+=(_tryUnzipVsix)
+_tryUnzipVsix() {
+    if ! [[ "$curSrc" =~ \.(vsix|VSIX)$ ]]; then return 1; fi
+    unzip -qq "$curSrc"
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab341aad7ace..50f1114d31b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32592,6 +32592,8 @@ with pkgs;
 
   vscode-extensions = recurseIntoAttrs (callPackage ../applications/editors/vscode/extensions { });
 
+  vscode-registry-commons = callPackage ../applications/editors/vscode/extension-registries/commons { };
+
   vscodium = callPackage ../applications/editors/vscode/vscodium.nix { };
   vscodium-fhs = vscodium.fhs;
   vscodium-fhsWithPackages = vscodium.fhsWithPackages;
