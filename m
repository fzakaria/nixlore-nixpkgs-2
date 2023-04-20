From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] make-derivation.nix: warn that meta.available is deprecated
Date: Thu, 20 Apr 2023 21:30:25 +0000
Message-ID: <227342.patch.d0eb30919d52@nixpkgs.nixlore.dev>
In-Reply-To: <227342@nixpkgs.nixlore.dev>
References: <227342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227342/commits/d0eb30919d52d2dd425210899fef9d7c95c12cfa
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deprecate `meta.available` and recommend `lib.meta.availableOn
stdenv.hostPlatform` instead.

`meta.available` is affected by impure environment variables like
NIXPKGS_ALLOW_NONSOURCE. It's okay for environment variables like
that to cause a build to fail, but if we start switching
dependencies in and out based on meta.available we can get builds
that succeed differently when you flip those on.

This actually happened to me shortly after I started using
allowNonSource=false, and it was a total nightmare to debug:
https://github.com/NixOS/nixpkgs/pull/179648

Despite the similar-sounding name, lib.meta.availableOn doesn't have
this problem. It is unaffected by impure environment variables and
config.allowXYZ preferences.

https://github.com/NixOS/nixpkgs/pull/227120#discussion_r1173096638
---
 pkgs/stdenv/generic/check-meta.nix      |  2 +-
 pkgs/stdenv/generic/make-derivation.nix | 30 +++++++++++++++++++++----
 2 files changed, 27 insertions(+), 5 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 7f317c787b04..883f40479787 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -322,7 +322,7 @@ let
         }"
     else
       "key 'meta.${k}' is unrecognized; expected one of: \n  [${lib.concatMapStringsSep ", " (x: "'${x}'") (lib.attrNames metaTypes)}]";
-  checkMeta = meta: lib.optionals config.checkMeta (lib.remove null (lib.mapAttrsToList checkMetaAttr meta));
+  checkMeta = meta: lib.optionals config.checkMeta (lib.remove null (lib.mapAttrsToList checkMetaAttr (builtins.removeAttrs meta [ "available" ])));
 
   checkOutputsToInstall = attrs: let
       expectedOutputs = attrs.meta.outputsToInstall or [];
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 6cb494d46e5f..69ce069df189 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -536,10 +536,32 @@ else let
     } // {
       # Expose the result of the checks for everyone to see.
       inherit (validity) unfree broken unsupported insecure;
-      available = validity.valid != "no"
-               && (if config.checkMetaRecursively or false
-                   then lib.all (d: d.meta.available or true) references
-                   else true);
+      available =
+        let
+          message = lib.strings.replaceStrings ["\n"] [" "] ''
+            pkg.meta.available is deprecated; please do not use it
+            from within nixpkgs.  It depends on impure environment
+            variables (NIXPKGS_ALLOW_*) and config.allow* settings
+            which users expect should influence only the success or
+            failure of a build rather than which dependencies are
+            included.  Please consider using `lib.meta.availableOn
+            stdenv.hostPlatform pkg` instead
+          '';
+          valid = validity.valid != "no"
+                  && (if config.checkMetaRecursively or false
+                      then lib.all (d: d.meta.available or true) references
+                      else true);
+          # gross hack, remove when ofborg is fixed
+          inOfBorg =
+            lib.strings.hasSuffix ".gc-of-borg-stats.json"
+              (builtins.getEnv "NIX_SHOW_STATS_PATH");
+        in
+          # TODO: have Hydra and OfBorg `import check-meta.nix` and
+          # apply it to `pkg`, rather than embedding this value in
+          # pkg.meta.
+          if inOfBorg || (config.inHydra or false)
+          then valid
+          else lib.warn message valid;
     };
 
   checkedEnv =
