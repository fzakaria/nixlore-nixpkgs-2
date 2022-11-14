From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/stdenv: normalize attributes where setup.sh makes no distinction
Date: Mon, 14 Nov 2022 05:36:48 +0000
Message-ID: <201131.patch.f52545b4f60f@nixpkgs.nixlore.dev>
In-Reply-To: <201131@nixpkgs.nixlore.dev>
References: <201131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201131/commits/f52545b4f60ff65a39d01ac0712369d546a246e9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR normalizes the final attrset immediately before it is passed
to `builtins.derivation`, deleting attributes whose value is `[]`,
`""`, or `false` if `setup.sh` treats that particular value for that
particular attribute indentically to the attribute being absent.

As a result of this PR, it is possible to add, to an existing
derivation, an attribute with the form:

```
  hardeningFlags = lib.optionals stdenv.hostPlatform.isFrobnicator [
    ...
```

without triggering an unnecessary mass-rebuild unless Frobnicator is
one of the Hydra `supportedPlatforms`.  Previously it was necessary
to either use the non-idiomatic:

```
  if !stdenv.hostPlatform.isFrobnicator then null else [
```

or to trigger a mass-rebuild and suffer OfBorg's "red ovals of doom"
on the PR.  The latter case tends to lead to stale and forgotten PRs.

Recent example: https://github.com/NixOS/nixpkgs/pull/199978#discussion_r1021076072
---
 pkgs/stdenv/generic/make-derivation.nix | 45 ++++++++++++++++++++++++-
 1 file changed, 44 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 78cbad190a6e..e960c9618502 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -259,7 +259,7 @@ else let
     lib.unique (lib.concatMap (input: input.__propagatedImpureHostDeps or [])
       (lib.concatLists propagatedDependencies));
 
-  derivationArg =
+  derivationArgBeforeNormalization =
     (removeAttrs attrs
       ["meta" "passthru" "pos"
        "checkInputs" "installCheckInputs"
@@ -473,6 +473,49 @@ else let
                    else true);
     };
 
+  # Attribute key-value pairs which have the property that
+  # setup.sh's behavior is unchanged if the key-value pair is
+  # deleted.  This allows normalization of attributes, so that
+  # adding `makeFlags = lib.optionals unlikely [ ... ]` won't cause
+  # Hydra to rebuild if `!unlikely` for all of its build
+  # configurations.  Likewise for `lib.optionalString` and ordinary
+  # boolean conditions.
+  normalAttrs =
+    (lib.genAttrs [ "dontUnpack" "dontMakeSourcesWritable"
+      "setSourceRoot" "dontPatch" "dontConfigure" "dontAddPrefix"
+      "dontAddStaticConfigureFlags" "dontAddDisableDepTrack"
+      "dontFixLibtool" "dontDisableStatic" "dontBuild" "doCheck"
+      "dontInstall" "dontFixup" "dontStrip" "dontStripHost"
+      "dontStripTarget" "dontMoveSbin" "dontPatchELF"
+      "dontPatchShebangs" "dontPruneLibtoolFiles"
+      "separateDebugInfo" "doInstallCheck" "dontCopyDist"]
+      (_: false))
+    //
+    (lib.genAttrs [ "preUnpack" "postUnpack" "unpackCmd" "prePatch"
+      "postPatch" "configureScript" "prefix" "prefixKey"
+      "preConfigure" "postConfigure" "makefile" "preBuild"
+      "postBuild" "checkTarget" "preCheck" "postCheck" "preInstall"
+      "postInstall" "setupHook" "preFixup" "postFixup"
+      "preInstallCheck" "postInstallCheck" "preDist" "postDist" ]
+      (_: ""))
+    //
+    (lib.genAttrs [ "srcs" "patches" "patchFlags" "configureFlags"
+      "configureFlagsArray" "makeFlags" "makeFlagsArray"
+      "buildFlags" "buildFlagsArray" "checkFlags" "checkFlagsArray"
+      "checkInputs" "installTargets" "installFlags"
+      "installFlagsArray" "stripAllList" "stripAllFlags"
+      "stripDebugList" "stripDebugFlags" "forceShare"
+      "installCheckTarget" "installCheckFlags"
+      "installCheckFlagsArray" "installCheckInputs" "distTarget"
+      "distFlags" "distFlagsArray" "tarballs" ]
+      (_: []));
+  normalizeAttrs = arg:
+    lib.mapAttrs (name: value:
+      if normalAttrs.name or null == value
+      then null
+      else value) arg;
+  derivationArg = normalizeAttrs derivationArgBeforeNormalization;
+
 in
 
 lib.extendDerivation
