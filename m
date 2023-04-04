From: =?utf-8?q?Jakub_Soko=C5=82owski?= <jakub@status.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] invidious: allow for easy overriding of versions
Date: Tue, 04 Apr 2023 22:53:23 +0000
Message-ID: <224731.patch.1de4d1366220@nixpkgs.nixlore.dev>
In-Reply-To: <224731@nixpkgs.nixlore.dev>
References: <224731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224731/commits/1de4d136622009bc27b98eb8ce427431cd4e8d6f
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Loading `versions` in `let` block makes overriding it difficult.
In order to make this possible we need a `default.nix` that provides
`versions` to `videojs` and `lsquic` packages as well.

Signed-off-by: Jakub Sokołowski <jakub@status.im>
---
 pkgs/servers/invidious/default.nix   | 122 +++------------------------
 pkgs/servers/invidious/invidious.nix | 113 +++++++++++++++++++++++++
 pkgs/servers/invidious/lsquic.nix    |   8 +-
 pkgs/servers/invidious/videojs.nix   |   8 +-
 pkgs/top-level/all-packages.nix      |   7 +-
 5 files changed, 134 insertions(+), 124 deletions(-)
 create mode 100644 pkgs/servers/invidious/invidious.nix

diff --git a/pkgs/servers/invidious/default.nix b/pkgs/servers/invidious/default.nix
index 0b1cea5fd689..2ec1b5dac545 100644
--- a/pkgs/servers/invidious/default.nix
+++ b/pkgs/servers/invidious/default.nix
@@ -1,5 +1,5 @@
-{ lib, stdenv, crystal, fetchFromGitea, librsvg, pkg-config, libxml2, openssl, shards, sqlite, lsquic, videojs, nixosTests }:
-let
+{
+  callPackage,
   # All versions, revisions, and checksums are stored in ./versions.json.
   # The update process is the following:
   #   * pick the latest commit
@@ -12,113 +12,13 @@ let
   #     * update lsquic and boringssl if necessarry, lsquic.cr depends on
   #       the same version of lsquic and lsquic requires the boringssl
   #       commit mentioned in its README
-  versions = lib.importJSON ./versions.json;
-in
-crystal.buildCrystalPackage rec {
-  pname = "invidious";
-  inherit (versions.invidious) version;
-
-  src = fetchFromGitea {
-    domain = "gitea.invidious.io";
-    owner = "iv-org";
-    repo = pname;
-    fetchSubmodules = true;
-    inherit (versions.invidious) rev sha256;
-  };
-
-  postPatch =
-    let
-      # Replacing by the value (templates) of the variables ensures that building
-      # fails if upstream changes the way the metadata is formatted.
-      branchTemplate = ''{{ "#{`git branch | sed -n '/* /s///p'`.strip}" }}'';
-      commitTemplate = ''{{ "#{`git rev-list HEAD --max-count=1 --abbrev-commit`.strip}" }}'';
-      versionTemplate = ''{{ "#{`git log -1 --format=%ci | awk '{print $1}' | sed s/-/./g`.strip}" }}'';
-      # This always uses the latest commit which invalidates the cache even if
-      # the assets were not changed
-      assetCommitTemplate = ''{{ "#{`git rev-list HEAD --max-count=1 --abbrev-commit -- assets`.strip}" }}'';
-    in
-    ''
-      for d in ${videojs}/*; do ln -s "$d" assets/videojs; done
-
-      # Use the version metadata from the derivation instead of using git at
-      # build-time
-      substituteInPlace src/invidious.cr \
-          --replace ${lib.escapeShellArg branchTemplate} '"master"' \
-          --replace ${lib.escapeShellArg commitTemplate} '"${lib.substring 0 7 versions.invidious.rev}"' \
-          --replace ${lib.escapeShellArg versionTemplate} '"${lib.replaceStrings ["-"] ["."] (lib.substring 9 10 version)}"' \
-          --replace ${lib.escapeShellArg assetCommitTemplate} '"${lib.substring 0 7 versions.invidious.rev}"'
-
-      # Patch the assets and locales paths to be absolute
-      substituteInPlace src/invidious.cr \
-          --replace 'public_folder "assets"' 'public_folder "${placeholder "out"}/share/invidious/assets"'
-      substituteInPlace src/invidious/helpers/i18n.cr \
-          --replace 'File.read("locales/' 'File.read("${placeholder "out"}/share/invidious/locales/'
-
-      # Reference sql initialisation/migration scripts by absolute path
-      substituteInPlace src/invidious/database/base.cr \
-            --replace 'config/sql' '${placeholder "out"}/share/invidious/config/sql'
-
-      substituteInPlace src/invidious/user/captcha.cr \
-          --replace 'Process.run(%(rsvg-convert' 'Process.run(%(${lib.getBin librsvg}/bin/rsvg-convert'
-    '';
-
-  nativeBuildInputs = [ pkg-config shards ];
-  buildInputs = [ libxml2 openssl sqlite ];
-
-  format = "crystal";
-  shardsFile = ./shards.nix;
-  crystalBinaries.invidious = {
-    src = "src/invidious.cr";
-    options = [
-      "--release"
-      "--progress"
-      "--verbose"
-      "--no-debug"
-      "-Dskip_videojs_download"
-      "-Ddisable_quic"
-    ];
-  };
-
-  postConfigure = ''
-    # lib includes nix store paths which can’t be patched, so the links have to
-    # be dereferenced first.
-    cp -rL lib lib2
-    rm -r lib
-    mv lib2 lib
-    chmod +w -R lib
-    cp ${lsquic}/lib/liblsquic.a lib/lsquic/src/lsquic/ext
-  '';
-
-  postInstall = ''
-    mkdir -p $out/share/invidious/config
-
-    # Copy static parts
-    cp -r assets locales $out/share/invidious
-    cp -r config/sql $out/share/invidious/config
-  '';
-
-  # Invidious tries to open and validate config/config.yml, even when
-  # running --help. This specifies a minimal configuration in an
-  # environment variable. Even though the database and hmac_key are
-  # bogus, --help still works.
-  installCheckPhase = ''
-    INVIDIOUS_CONFIG="$(cat <<EOF
-    database_url: sqlite3:///dev/null
-    hmac_key: "this-is-required"
-    EOF
-    )" $out/bin/invidious --help
-  '';
-
-  passthru = {
-    inherit lsquic;
-    tests = { inherit (nixosTests) invidious; };
-    updateScript = ./update.sh;
-  };
-
-  meta = with lib; {
-    description = "An open source alternative front-end to YouTube";
-    homepage = "https://invidious.io/";
-    license = licenses.agpl3;
-    maintainers = with maintainers; [ infinisil sbruder ];
-  };
+  versions ? (builtins.fromJSON (builtins.readFile ./versions.json))
+}:
+
+callPackage ./invidious.nix {
+  inherit versions;
+  # needs a specific version of lsquic
+  lsquic = callPackage ./lsquic.nix { inherit versions; };
+  # normally video.js is downloaded at build time
+  videojs = callPackage ./videojs.nix { inherit versions; };
 }
diff --git a/pkgs/servers/invidious/invidious.nix b/pkgs/servers/invidious/invidious.nix
new file mode 100644
index 000000000000..4de63d57597b
--- /dev/null
+++ b/pkgs/servers/invidious/invidious.nix
@@ -0,0 +1,113 @@
+{
+  lib, stdenv, crystal, fetchFromGitea, librsvg, pkg-config, libxml2, openssl, shards, sqlite, lsquic, videojs, nixosTests,
+  versions ? (builtins.fromJSON (builtins.readFile ./versions.json))
+}:
+
+crystal.buildCrystalPackage rec {
+  pname = "invidious";
+  inherit (versions.invidious) version;
+
+  src = fetchFromGitea {
+    domain = "gitea.invidious.io";
+    owner = "iv-org";
+    repo = pname;
+    fetchSubmodules = true;
+    inherit (versions.invidious) rev sha256;
+  };
+
+  postPatch =
+    let
+      # Replacing by the value (templates) of the variables ensures that building
+      # fails if upstream changes the way the metadata is formatted.
+      branchTemplate = ''{{ "#{`git branch | sed -n '/* /s///p'`.strip}" }}'';
+      commitTemplate = ''{{ "#{`git rev-list HEAD --max-count=1 --abbrev-commit`.strip}" }}'';
+      versionTemplate = ''{{ "#{`git log -1 --format=%ci | awk '{print $1}' | sed s/-/./g`.strip}" }}'';
+      # This always uses the latest commit which invalidates the cache even if
+      # the assets were not changed
+      assetCommitTemplate = ''{{ "#{`git rev-list HEAD --max-count=1 --abbrev-commit -- assets`.strip}" }}'';
+    in
+    ''
+      for d in ${videojs}/*; do ln -s "$d" assets/videojs; done
+
+      # Use the version metadata from the derivation instead of using git at
+      # build-time
+      substituteInPlace src/invidious.cr \
+          --replace ${lib.escapeShellArg branchTemplate} '"master"' \
+          --replace ${lib.escapeShellArg commitTemplate} '"${lib.substring 0 7 versions.invidious.rev}"' \
+          --replace ${lib.escapeShellArg versionTemplate} '"${lib.replaceStrings ["-"] ["."] (lib.substring 9 10 version)}"' \
+          --replace ${lib.escapeShellArg assetCommitTemplate} '"${lib.substring 0 7 versions.invidious.rev}"'
+
+      # Patch the assets and locales paths to be absolute
+      substituteInPlace src/invidious.cr \
+          --replace 'public_folder "assets"' 'public_folder "${placeholder "out"}/share/invidious/assets"'
+      substituteInPlace src/invidious/helpers/i18n.cr \
+          --replace 'File.read("locales/' 'File.read("${placeholder "out"}/share/invidious/locales/'
+
+      # Reference sql initialisation/migration scripts by absolute path
+      substituteInPlace src/invidious/database/base.cr \
+            --replace 'config/sql' '${placeholder "out"}/share/invidious/config/sql'
+
+      substituteInPlace src/invidious/user/captcha.cr \
+          --replace 'Process.run(%(rsvg-convert' 'Process.run(%(${lib.getBin librsvg}/bin/rsvg-convert'
+    '';
+
+  nativeBuildInputs = [ pkg-config shards ];
+  buildInputs = [ libxml2 openssl sqlite ];
+
+  format = "crystal";
+  shardsFile = ./shards.nix;
+  crystalBinaries.invidious = {
+    src = "src/invidious.cr";
+    options = [
+      "--release"
+      "--progress"
+      "--verbose"
+      "--no-debug"
+      "-Dskip_videojs_download"
+      "-Ddisable_quic"
+    ];
+  };
+
+  postConfigure = ''
+    # lib includes nix store paths which can’t be patched, so the links have to
+    # be dereferenced first.
+    cp -rL lib lib2
+    rm -r lib
+    mv lib2 lib
+    chmod +w -R lib
+    cp ${lsquic}/lib/liblsquic.a lib/lsquic/src/lsquic/ext
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/invidious/config
+
+    # Copy static parts
+    cp -r assets locales $out/share/invidious
+    cp -r config/sql $out/share/invidious/config
+  '';
+
+  # Invidious tries to open and validate config/config.yml, even when
+  # running --help. This specifies a minimal configuration in an
+  # environment variable. Even though the database and hmac_key are
+  # bogus, --help still works.
+  installCheckPhase = ''
+    INVIDIOUS_CONFIG="$(cat <<EOF
+    database_url: sqlite3:///dev/null
+    hmac_key: "this-is-required"
+    EOF
+    )" $out/bin/invidious --help
+  '';
+
+  passthru = {
+    inherit lsquic;
+    tests = { inherit (nixosTests) invidious; };
+    updateScript = ./update.sh;
+  };
+
+  meta = with lib; {
+    description = "An open source alternative front-end to YouTube";
+    homepage = "https://invidious.io/";
+    license = licenses.agpl3;
+    maintainers = with maintainers; [ infinisil sbruder ];
+  };
+}
diff --git a/pkgs/servers/invidious/lsquic.nix b/pkgs/servers/invidious/lsquic.nix
index 9c88ae004aab..a80a1957e17a 100644
--- a/pkgs/servers/invidious/lsquic.nix
+++ b/pkgs/servers/invidious/lsquic.nix
@@ -1,7 +1,9 @@
-{ lib, boringssl, stdenv, fetchgit, fetchFromGitHub, fetchurl, cmake, zlib, perl, libevent }:
-let
-  versions = lib.importJSON ./versions.json;
+{
+  lib, boringssl, stdenv, fetchgit, fetchFromGitHub, fetchurl, cmake, zlib, perl, libevent,
+  versions ? (builtins.fromJSON (builtins.readFile ./versions.json))
+}:
 
+let
   fetchGitilesPatch = { name, url, sha256 }:
     fetchurl {
       url = "${url}%5E%21?format=TEXT";
diff --git a/pkgs/servers/invidious/videojs.nix b/pkgs/servers/invidious/videojs.nix
index 4016f8e1258d..8af00e4a58db 100644
--- a/pkgs/servers/invidious/videojs.nix
+++ b/pkgs/servers/invidious/videojs.nix
@@ -1,8 +1,8 @@
-{ lib, stdenvNoCC, cacert, crystal, openssl, pkg-config, invidious }:
+{
+  lib, stdenvNoCC, cacert, crystal, openssl, pkg-config, invidious,
+  versions ? (builtins.fromJSON (builtins.readFile ./versions.json))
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
 
