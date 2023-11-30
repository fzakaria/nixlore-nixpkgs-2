From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invidious: allow for easy overriding of versions
Date: Thu, 30 Nov 2023 15:49:10 +0000
Message-ID: <224731.c1834037860@nixpkgs.nixlore.dev>
In-Reply-To: <224731@nixpkgs.nixlore.dev>
References: <224731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224731#issuecomment-1834037860
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came up with a different solution which allows to override invidious' lsquic or videojs as well (and also does not use a new default.nix).

We keep `lsquic` and `videojs` as arguments to `invidious` so they can be overriden, but we cannot use `lsquic` because nixpkgs will autofill it with `pkgs.lsquic` *(`pkgs.callPackage ({ lib ? "test", emptyDirectory }: builtins.trace lib emptyDirectory) {}'` prints `lib` instead of `"test"`)*, so I renamed `lsquic` and `videojs` to `lsquic'` and `videojs'` respectively.

Maybe we could work around that with a test `if lsquic == pkgs.lsquic then callPackage ./lsquic { inherit versions; } else lsquic` but I do not like it.

```diff
diff --git a/pkgs/servers/invidious/default.nix b/pkgs/servers/invidious/default.nix
index 0b1cea5fd689..8d2f11fdc52f 100644
--- a/pkgs/servers/invidious/default.nix
+++ b/pkgs/servers/invidious/default.nix
@@ -1,19 +1,50 @@
-{ lib, stdenv, crystal, fetchFromGitea, librsvg, pkg-config, libxml2, openssl, shards, sqlite, lsquic, videojs, nixosTests }:
-let
-  # All versions, revisions, and checksums are stored in ./versions.json.
-  # The update process is the following:
-  #   * pick the latest commit
-  #   * update .invidious.rev, .invidious.version, and .invidious.sha256
-  #   * prefetch the videojs dependencies with scripts/fetch-player-dependencies.cr
-  #     and update .videojs.sha256 (they are normally fetched during build
-  #     but nix's sandboxing does not allow that)
-  #   * if shard.lock changed
-  #     * recreate shards.nix by running crystal2nix
-  #     * update lsquic and boringssl if necessarry, lsquic.cr depends on
-  #       the same version of lsquic and lsquic requires the boringssl
-  #       commit mentioned in its README
-  versions = lib.importJSON ./versions.json;
-in
+{ lib
+, stdenv
+, callPackage
+, crystal
+, fetchFromGitea
+, librsvg
+, pkg-config
+, libxml2
+, openssl
+, shards
+, sqlite
+, nixosTests
+, versions ? lib.importJSON ./versions.json
+, lsquic' ? callPackage ./lsquic.nix { inherit versions; }
+, videojs' ? callPackage ./videojs.nix { inherit versions; }
+}:
+
+# All versions, revisions, and checksums are stored in ./versions.json.
+# The update process is the following:
+#   * pick the latest commit
+#   * update .invidious.rev, .invidious.version, and .invidious.sha256
+#   * prefetch the videojs dependencies with scripts/fetch-player-dependencies.cr
+#     and update .videojs.sha256 (they are normally fetched during build
+#     but nix's sandboxing does not allow that)
+#   * if shard.lock changed
+#     * recreate shards.nix by running crystal2nix
+#     * update lsquic and boringssl if necessarry, lsquic.cr depends on
+#       the same version of lsquic and lsquic requires the boringssl
+#       commit mentioned in its README
+#
+# The used versions, revisions, and checksums can be overridden like this:
+#   invidious.override {
+#     versions = lib.importJSON (fetchurl {
+#       url = "https://github.com/NixOS/nixpkgs/raw/0757162b3af0243ca38ff3327235a1d2965073a7/pkgs/servers/invidious/versions.json";
+#       hash = "sha256-0HbnMc4NPo8XRD4g60l5Xl1COHPnOba7SVhw7C8q4eg=";
+#     });
+#   }
+#
+# Additionally invidious' lsquic or videojs can be overridden as well:
+#   invidious.override {
+#     lsquic' = ...
+#     videojs' = ...
+#   }
+# Not the trailing single quote ('), this is necessary so nixpkgs does not
+# autofill the argument with its global lsquic but we can use our pinned
+# version from ./lsquic.nix.
+
 crystal.buildCrystalPackage rec {
   pname = "invidious";
   inherit (versions.invidious) version;
@@ -38,7 +69,7 @@ crystal.buildCrystalPackage rec {
       assetCommitTemplate = ''{{ "#{`git rev-list HEAD --max-count=1 --abbrev-commit -- assets`.strip}" }}'';
     in
     ''
-      for d in ${videojs}/*; do ln -s "$d" assets/videojs; done
+      for d in ${videojs'}/*; do ln -s "$d" assets/videojs; done
 
       # Use the version metadata from the derivation instead of using git at
       # build-time
@@ -86,7 +117,7 @@ crystal.buildCrystalPackage rec {
     rm -r lib
     mv lib2 lib
     chmod +w -R lib
-    cp ${lsquic}/lib/liblsquic.a lib/lsquic/src/lsquic/ext
+    cp ${lsquic'}/lib/liblsquic.a lib/lsquic/src/lsquic/ext
   '';
 
   postInstall = ''
@@ -110,7 +141,7 @@ crystal.buildCrystalPackage rec {
   '';
 
   passthru = {
-    inherit lsquic;
+    lsquic = lsquic';
     tests = { inherit (nixosTests) invidious; };
     updateScript = ./update.sh;
   };
diff --git a/pkgs/servers/invidious/lsquic.nix b/pkgs/servers/invidious/lsquic.nix
index 9c88ae004aab..69f38a78c48b 100644
--- a/pkgs/servers/invidious/lsquic.nix
+++ b/pkgs/servers/invidious/lsquic.nix
@@ -1,7 +1,20 @@
-{ lib, boringssl, stdenv, fetchgit, fetchFromGitHub, fetchurl, cmake, zlib, perl, libevent }:
-let
-  versions = lib.importJSON ./versions.json;
+{ lib
+, stdenv
+, fetchgit
+, fetchFromGitHub
+, fetchurl
+# build dependencies
+, cmake
+, perl
+# runtime dependencies
+, boringssl
+, zlib
+, libevent
+# version and revision info
+, versions ? lib.importJSON ./versions.json
+}:
 
+let
   fetchGitilesPatch = { name, url, sha256 }:
     fetchurl {
       url = "${url}%5E%21?format=TEXT";
diff --git a/pkgs/servers/invidious/videojs.nix b/pkgs/servers/invidious/videojs.nix
index 4016f8e1258d..769c2e326438 100644
--- a/pkgs/servers/invidious/videojs.nix
+++ b/pkgs/servers/invidious/videojs.nix
@@ -1,8 +1,13 @@
-{ lib, stdenvNoCC, cacert, crystal, openssl, pkg-config, invidious }:
+{ lib
+, stdenvNoCC
+, cacert
+, crystal
+, openssl
+, pkg-config
+, invidious
+, versions ? lib.importJSON ./versions.json
+}:
 
-let
-  versions = lib.importJSON ./versions.json;
-in
 stdenvNoCC.mkDerivation {
   name = "videojs";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 10b74e08d521..8ca013f150c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9441,12 +9441,7 @@ with pkgs;
 
   internetarchive = with python3Packages; toPythonApplication internetarchive;
 
-  invidious = callPackage ../servers/invidious {
-    # needs a specific version of lsquic
-    lsquic = callPackage ../servers/invidious/lsquic.nix { };
-    # normally video.js is downloaded at build time
-    videojs = callPackage ../servers/invidious/videojs.nix { };
-  };
+  invidious = callPackage ../servers/invidious { };
 
   invoice2data  = callPackage ../tools/text/invoice2data  { };
 
```

All of this might actually be a use case for `lib.makeScope` but I do not really understand it.
