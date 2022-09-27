From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby: Make version overridable
Date: Tue, 27 Sep 2022 12:57:32 +0000
Message-ID: <193174.patch.ed87cb9f3498@nixpkgs.nixlore.dev>
In-Reply-To: <193174@nixpkgs.nixlore.dev>
References: <193174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193174/commits/ed87cb9f349824f614e143f2f24ec64667e97b1f
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, because the `version` attrset passed to `generic` was not
overridable, trying to use this to change the Ruby version to, e.g., a
different point release like so:

```
final: prev: {
  ruby_3_1_1 = prev.ruby_3_1.overrideAttrs (old: {
    version = "3.1.1";
    src = fetchurl { ... };
  });
}
```

would result in some unexpected behavior as the original version would
still be used. For example, the shared library built would be for the
*original* version, not the overridden one, and so have a confusing
name like `libruby-3.1.2.so.3.1.1`.

This moves the args to `generic` into the `makeOverridable` function,
allowing something like this:

```
final: prev: {
  ruby_3_1_1 = ruby_3_1.override {
    version = let
      rubyVersion = import ../development/interpreters/ruby/ruby-version.nix { inherit lib; };
    in rubyVersion "3" "1" "1" "";
    sha256 = "...";
    patchsetsVersion = ruby_3_1.passthru.version; # or = null
  };
}
```

As `patchsets.nix` in nixpkgs uses specific versions, optionally allow
using patchsets from a different version than `versions` to, e.g., use
those of a similar release. Or just specify `null` to ignore them.

This is helpful for some downstream consumers as they may get a specific
version they need without needing to patch nixpkgs, pin old nixpkgs, or
maintain out-of-tree copies of the derivations. As nixpkgs is not
explicitly supporting different versions, the burden is still largely on
downstream. Meanwhile, it may help encourage adoption by providing more
flexibility to downstreams that need it.
---
 .../development/interpreters/ruby/default.nix | 42 ++++++++++---------
 1 file changed, 23 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 524734b5a5fa..c9b32e9282ae 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -18,9 +18,8 @@ let
   # Contains the ruby version heuristics
   rubyVersion = import ./ruby-version.nix { inherit lib; };
 
-  generic = { version, sha256 }: let
-    ver = version;
-    atLeast30 = lib.versionAtLeast ver.majMin "3.0";
+  generic = { version, sha256 } @ genericArgs: let
+    allArgs = args // genericArgs;
     self = lib.makeOverridable (
       { stdenv, buildPackages, lib
       , fetchurl, fetchpatch, fetchFromSavannah, fetchFromGitHub
@@ -54,13 +53,23 @@ let
           rubygemsSupport = false;
         }
       , useBaseRuby ? stdenv.hostPlatform != stdenv.buildPlatform || useRailsExpress
+      , version
+      , sha256
+      , patchsetsVersion ? version
       }:
+      let
+        atLeast30 = lib.versionAtLeast version.majMin "3.0";
+        patchsets = (import ./patchsets.nix {
+          inherit patchSet useRailsExpress ops fetchpatch;
+          patchLevel = patchsetsVersion.patchLevel;
+        }).${patchsetsVersion.majMinTiny};
+      in
       stdenv.mkDerivation rec {
         pname = "ruby";
         inherit version;
 
         src = fetchurl {
-          url = "https://cache.ruby-lang.org/pub/ruby/${ver.majMin}/ruby-${ver}.tar.gz";
+          url = "https://cache.ruby-lang.org/pub/ruby/${version.majMin}/ruby-${version}.tar.gz";
           inherit sha256;
         };
 
@@ -76,7 +85,7 @@ let
           ++ (op fiddleSupport libffi)
           ++ (ops cursesSupport [ ncurses readline ])
           ++ (op zlibSupport zlib)
-          ++ (op (lib.versionOlder ver.majMin "3.0" && opensslSupport) openssl_1_1)
+          ++ (op (lib.versionOlder version.majMin "3.0" && opensslSupport) openssl_1_1)
           ++ (op (atLeast30 && opensslSupport) openssl_1_1)
           ++ (op gdbmSupport gdbm)
           ++ (op yamlSupport libyaml)
@@ -91,11 +100,8 @@ let
         enableParallelBuilding = true;
 
         patches =
-          (import ./patchsets.nix {
-            inherit patchSet useRailsExpress ops fetchpatch;
-            patchLevel = ver.patchLevel;
-          }).${ver.majMinTiny}
-          ++ op (lib.versionOlder ver.majMin "3.1") ./do-not-regenerate-revision.h.patch
+          (if !builtins.isNull patchsetsVersion then patchsets else [ ])
+          ++ op (lib.versionOlder version.majMin "3.1") ./do-not-regenerate-revision.h.patch
           ++ op (atLeast30 && useBaseRuby) ./do-not-update-gems-baseruby.patch
           ++ ops (!atLeast30 && rubygemsSupport) [
             # We upgrade rubygems to a version that isn't compatible with the
@@ -200,8 +206,8 @@ let
           }
           addRubyLibPath() {
             addToSearchPath RUBYLIB \$1/lib/ruby/site_ruby
-            addToSearchPath RUBYLIB \$1/lib/ruby/site_ruby/${ver.libDir}
-            addToSearchPath RUBYLIB \$1/lib/ruby/site_ruby/${ver.libDir}/${stdenv.hostPlatform.system}
+            addToSearchPath RUBYLIB \$1/lib/ruby/site_ruby/${version.libDir}
+            addToSearchPath RUBYLIB \$1/lib/ruby/site_ruby/${version.libDir}/${stdenv.hostPlatform.system}
           }
 
           addEnvHooks "$hostOffset" addGemPath
@@ -234,10 +240,10 @@ let
         };
 
         passthru = rec {
-          version = ver;
+          inherit version;
           rubyEngine = "ruby";
-          libPath = "lib/${rubyEngine}/${ver.libDir}";
-          gemPath = "lib/${rubyEngine}/gems/${ver.libDir}";
+          libPath = "lib/${rubyEngine}/${version.libDir}";
+          gemPath = "lib/${rubyEngine}/gems/${version.libDir}";
           devEnv = import ./dev.nix {
             inherit buildEnv bundler bundix;
             ruby = self;
@@ -253,12 +259,10 @@ let
           inherit baseRuby;
         };
       }
-    ) args; in self;
+    ) allArgs;
+  in self;
 
 in {
-  mkRubyVersion = rubyVersion;
-  mkRuby = generic;
-
   ruby_2_7 = generic {
     version = rubyVersion "2" "7" "6" "";
     sha256 = "042xrdk7hsv4072bayz3f8ffqh61i8zlhvck10nfshllq063n877";
