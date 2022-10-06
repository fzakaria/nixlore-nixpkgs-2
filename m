From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] minetestWithPackages: rename, many changes
Date: Thu, 06 Oct 2022 12:36:35 +0000
Message-ID: <194749.patch.b5fe77f55911@nixpkgs.nixlore.dev>
In-Reply-To: <194749@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749/commits/b5fe77f5591166dc287fa2c4c0a1137f9a5b41ff
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add support for games
* rename from minetestWithMods
* add contentdb package set generator, move existing mods to extra-packages
* remove from extra-packages abandoned mods and mods that are in contentdb
* general improvements
---
 .github/CODEOWNERS                            |   4 +
 .../scripts/update-minetest-packages.tcl      | 222 ++++++++++++++++++
 pkgs/games/minetest/minetest-with-mods.nix    |  29 ---
 .../games/minetest/minetest-with-packages.nix |  57 +++++
 .../minetest/packages/build-minetest-mod.nix  |  33 ---
 .../packages/build-minetest-package.nix       |  42 ++++
 .../minetest/packages/contentdb/README.md     |  35 +++
 .../minetest/packages/contentdb/default.nix   |  17 ++
 .../contentdb/fetch-from-contentdb.nix        |  25 ++
 pkgs/games/minetest/packages/default.nix      |  67 +-----
 .../minetest/packages/extra-packages.nix      |  43 ++++
 pkgs/top-level/all-packages.nix               |  12 +-
 12 files changed, 456 insertions(+), 130 deletions(-)
 create mode 100755 maintainers/scripts/update-minetest-packages.tcl
 delete mode 100644 pkgs/games/minetest/minetest-with-mods.nix
 create mode 100644 pkgs/games/minetest/minetest-with-packages.nix
 delete mode 100644 pkgs/games/minetest/packages/build-minetest-mod.nix
 create mode 100644 pkgs/games/minetest/packages/build-minetest-package.nix
 create mode 100644 pkgs/games/minetest/packages/contentdb/README.md
 create mode 100644 pkgs/games/minetest/packages/contentdb/default.nix
 create mode 100644 pkgs/games/minetest/packages/contentdb/fetch-from-contentdb.nix
 create mode 100644 pkgs/games/minetest/packages/extra-packages.nix

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index b687c1572d67..3fe57942775f 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -288,3 +288,7 @@
 # Dotnet
 /pkgs/build-support/dotnet          @IvarWithoutBones
 /pkgs/development/compilers/dotnet  @IvarWithoutBones
+
+# Minetest
+/pkgs/games/minetest                                       @fgaz
+/maintainers/scripts/update-minetest-packages.tcl          @fgaz
diff --git a/maintainers/scripts/update-minetest-packages.tcl b/maintainers/scripts/update-minetest-packages.tcl
new file mode 100755
index 000000000000..6424fa622668
--- /dev/null
+++ b/maintainers/scripts/update-minetest-packages.tcl
@@ -0,0 +1,222 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i tclsh -p tcl tcllib curl
+
+# Generate a nix description of all packages in Minetest's ContentDB.
+# See pkgs/games/minetest/packages/contentdb/README.md
+# for more info about this script
+
+package require Tcl 8.6
+package require Thread 2.8
+package require cmdline 1.5
+package require dicttool 1.1
+
+# TODO add base_url and user agent
+set options {
+  {j.arg 1 "Max jobs to run in parallel. Larger values may cause rate limiting."}
+  {offline "Don't fetch new packages, just rebuild the .nix file from the cache."}
+  {cache.arg "pkgs/games/minetest/packages/contentdb/cache.tcl" "Cache file to use"}
+  {output.arg "pkgs/games/minetest/packages/contentdb/default.nix" "File to"}
+}
+
+try {
+  array set params [::cmdline::getoptions argv $options "\[-j NUM\]\noptions:"]
+} trap {CMDLINE USAGE} {msg o} {
+  puts stderr $msg
+  exit 2
+}
+
+# Stuff that's used in worker threads
+set lib {
+  package require http 2.9
+  package require json 1.3
+
+  set base_url "https://content.minetest.net"
+  set user_agent "nixpkgs minetest mods updater https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/minetest/packages/contentdb/README.md"
+
+
+  proc fetchjson_with_backoff {backoff url} {
+    global user_agent
+    try {
+      json::json2dict [exec -ignorestderr curl --silent --fail --show-error -A $user_agent -L $url]
+    } trap CHILDSTATUS {results options} {
+      # If it's not 200 OK, wait and retry
+      # TODO fail on 4xx errors except error 429 Too Many Requests
+      if {[lindex [dict get $options -errorcode] 2] == 22} then {
+        after $backoff
+        tailcall fetchjson_with_backoff [expr $backoff * 2] $url
+      } else {
+        error "Fetch failure"
+      }
+    }
+  }
+  proc fetchjson url {fetchjson_with_backoff 2000 $url}
+
+  proc build_package_path {author pname} {
+    string cat packages/ [::http::quoteString $author] / [::http::quoteString $pname]
+  }
+  proc build_src {author pname version_id} {
+    global base_url
+    string cat "$base_url/[build_package_path $author $pname]/releases/$version_id/download/"
+  }
+
+  proc fetch_package {author pname version_id} {
+    global base_url
+    # packages/user_name/pkg_name
+    set package_path [build_package_path $author $pname]
+    puts stderr "Fetching $author/$pname..."
+
+    # Fetch metadata
+    set meta [fetchjson "$base_url/api/$package_path"]
+    set release [fetchjson "$base_url/api/$package_path/releases/$version_id"]
+    set licenses [
+      lsort -unique [list [dict get $meta license] [dict get $meta media_license]]
+    ]
+
+    # Fetch and hash package
+    set src [build_src $author $pname $version_id]
+    puts stderr $src
+    # NOTE: we don't use --unpack (and fetchzip in fetchFromContentDB) because
+    # of this nix bug: https://github.com/NixOS/nix/issues/4499
+    # For example this package triggers it:
+    # https://content.minetest.net/packages/D00Med/vehicles/releases/13681/download/
+    set hash [exec -ignorestderr nix-prefetch-url --type sha256 $src]
+
+    # Return new cache entry
+    list [list $author $pname] [dict create \
+      version_id $version_id \
+      version [dict get $release title] \
+      type [dict get $meta type] \
+      hash $hash \
+      licenses $licenses \
+      description [dict get $meta short_description] \
+      homepage [dict get $meta website]
+    ]
+  }
+}
+eval $lib
+
+# Read cache file
+if {[file exists $params(cache)]} then {
+  set cachech [open $params(cache)]
+  set old_cache [read $cachech]
+  close $cachech
+} else {
+  set old_cache [dict create]
+}
+
+if {$params(offline)} then {
+  set new_cache $old_cache
+} else {
+  set new_cache [dict create]
+
+  # Get package list
+  set packages [fetchjson https://content.minetest.net/api/packages?fmt=short]
+
+  # Get new package data in parallel
+  set pool [tpool::create -minworkers $params(j) -maxworkers $params(j) -initcmd $lib]
+  set jobs [list]
+  foreach p $packages {
+    set package_id [list [dict get $p author] [dict get $p name]]
+    if {
+      [dict exists $old_cache $package_id] &&
+      [dict get [dict get $old_cache $package_id] version_id] == [dict get $p release]
+    } then {
+      dict set new_cache $package_id [dict get $old_cache $package_id]
+    } else {
+      lappend jobs [tpool::post -nowait $pool [
+        list fetch_package [dict get $p author] [dict get $p name] [dict get $p release]
+      ]]
+    }
+  }
+  set jobs_ $jobs
+  while {[llength $jobs] > 0} {
+    puts stderr [string cat "Jobs remaining: " [llength $jobs]]
+    tpool::wait $pool $jobs jobs
+  }
+  foreach j $jobs_ {
+    set result [tpool::get $pool $j]
+    dict set new_cache [lindex $result 0] [lindex $result 1]
+  }
+}
+
+# Get better diffs by sorting the packages
+set new_cache [lsort -stride 2 $new_cache]
+
+# Make a string suitable for use in store paths
+# Simpler version of sanitizeDerivationName
+proc sanitize_drv str {
+  regsub -all {[^A-Za-z0-9_\-.]} $str "_"
+}
+
+# Make a string suitable for use between quotes
+proc sanitize_str str {
+  set str [regsub -all "\"" $str "\\\""]
+  set str [regsub -all {\\} $str "\\\\"]
+  set str [regsub -all "$\{" $str "$$\{"]
+  regsub -all {\s+} $str " "
+}
+
+# subst may generate lines consisting of spaces only.
+# When nixpkgs will be autoformatted, change this to run the formatter instead.
+proc remove_stray_spaces str {
+  join [lmap line [split $str "\n"] {regsub {^\s+$} $line ""}] "\n"
+}
+
+# Build nix strings
+set nix_packages [dict values [dict map {package_id p} $new_cache {dict with p {
+  set author [lindex $package_id 0]
+  set pname [lindex $package_id 1]
+  set licenses [lmap l $licenses {
+    switch $l {
+      "Other (Free/Open)"       {string cat "lib.licenses.free"  }
+      "Other (Non-free/Closed)" {string cat "lib.licenses.unfree"}
+      default                   {string cat "spdx.\"$l\""        }
+    }
+  }]
+  subst {
+    "[sanitize_drv $author]"."[sanitize_drv $pname]" = buildMinetestPackage rec {
+      type = "$type";
+      pname = "[sanitize_drv $pname]";
+      version = "[sanitize_drv $version]";
+      src = fetchFromContentDB {
+        author = "[sanitize_str $author]";
+        technicalName = "[sanitize_str $pname]";
+        release = $version_id;
+        versionName = "[sanitize_str $version]";
+        sha256 = "$hash";
+      };
+      meta = src.meta // {
+        license = \[ [join $licenses] \];
+        description = "[sanitize_str $description]";
+        [if {$homepage != "null"} then {subst {
+          homepage = "[sanitize_str $homepage]";
+        }}]
+      };
+    };
+  }
+}}]]
+
+set cachech [open $params(cache) w]
+puts $cachech $new_cache
+# Or prettyprinted: (FIXME this mangles the descriptions -- need a max level)
+#puts $cachech [dict print $new_cache]
+# Or json (requires tcllib 1.21) (slower)
+#puts $cachech [json::write object {*}[dict map {k v} $new_cache {json::write object-strings {*}$v}]]
+close $cachech
+
+set outputch [open $params(output) w]
+puts $outputch [remove_stray_spaces [subst {
+# Automatically generated with maintainers/scripts/update-minetest-packages.tcl
+# DO NOT EDIT
+
+{ lib, buildMinetestPackage, fetchFromContentDB }:
+
+let spdx = lib.listToAttrs
+  (lib.filter (attr: attr.name != null)
+    (lib.mapAttrsToList (n: l: lib.nameValuePair (l.spdxId or null) l)
+      lib.licenses));
+
+in {
+  [join $nix_packages]
+}
+}]]
diff --git a/pkgs/games/minetest/minetest-with-mods.nix b/pkgs/games/minetest/minetest-with-mods.nix
deleted file mode 100644
index 97e9bb8e5dba..000000000000
--- a/pkgs/games/minetest/minetest-with-mods.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-pkgs:
-pkgs.lib.flip (
-  modSelect:
-
-  pkgs.makeOverridable
-    (
-      { minetest-mods
-      , minetest
-      }:
-
-      let
-        mods = modSelect minetest-mods;
-        modPaths = builtins.concatStringsSep
-          ":"
-          (map (mod: "${mod}/share/minetest/mods") mods);
-      in
-      pkgs.symlinkJoin {
-        name = "minetest-with-mods";
-        buildInputs = [ pkgs.makeWrapper ];
-        paths = [
-          minetest
-        ] ++ mods;
-        postBuild = ''
-          wrapProgram $out/bin/minetest \
-            --prefix MINETEST_MOD_PATH : ${modPaths}
-        '';
-      }
-    )
-)
diff --git a/pkgs/games/minetest/minetest-with-packages.nix b/pkgs/games/minetest/minetest-with-packages.nix
new file mode 100644
index 000000000000..4fcb50aac3e5
--- /dev/null
+++ b/pkgs/games/minetest/minetest-with-packages.nix
@@ -0,0 +1,57 @@
+{ lib
+, symlinkJoin
+, makeWrapper
+, minetest
+, minetestPackages
+}:
+
+packageSelect:
+
+let selectedPackages = packageSelect minetestPackages; in
+
+assert lib.assertMsg
+  (lib.filter (p: (p.drvAttrs.type or "mod") == "txp") selectedPackages == [])
+  "Installing texture packs through nix is not yet supported, \
+  due to https://github.com/minetest/minetest/issues/12835";
+
+symlinkJoin {
+  name = "minetest-with-packages";
+
+  # NOTE: We can't put selectedPackages here, because having symlinks inside
+  # minetest mods breaks mod security. Instead, we non-recursively link the
+  # package directories in postBuild.
+  paths = [
+    minetest
+  ];
+
+  buildInputs = [
+    makeWrapper
+  ];
+
+  postBuild = ''
+    # Merge packages
+    mkdir -p $out/share/minetest/mods
+    mkdir -p $out/share/minetest/games
+    mkdir -p $out/share/minetest/textures
+    for package in ${lib.escapeShellArgs selectedPackages}; do
+      for mod in "$package"/share/minetest/mods/*; do
+        ln -s "$mod" "$out/share/minetest/mods/$(basename "$mod")"
+      done
+      for game in "$package"/share/minetest/games/*; do
+        ln -s "$game" "$out/share/minetest/games/$(basename "$game")"
+      done
+      for txp in "$package"/share/minetest/textures/*; do
+        ln -s "$txp" "$out/share/minetest/textures/$(basename "$txp")"
+      done
+    done
+
+    # Point minetest executables to packages
+    for bin in $out/bin/{minetest,minetestserver}; do
+      if [ -e $bin ]; then
+        wrapProgram $bin \
+          --prefix MINETEST_MOD_PATH : "$out/share/minetest/mods" \
+          --prefix MINETEST_SUBGAME_PATH : "$out/share/minetest/games"
+      fi
+    done
+  '';
+}
diff --git a/pkgs/games/minetest/packages/build-minetest-mod.nix b/pkgs/games/minetest/packages/build-minetest-mod.nix
deleted file mode 100644
index 657051482fbc..000000000000
--- a/pkgs/games/minetest/packages/build-minetest-mod.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{stdenv}:
-
-rec {
-  buildMinetestMod =
-    attrs@{
-      name ? "${attrs.pname}",
-      namePrefix ? "",
-      src,
-      unpackPhase ? "",
-      configurePhase ? "",
-      buildPhase ? "",
-      preInstall ? "",
-      postInstall ? "",
-      path ? ".",
-      addonInfo ? null,
-      ...
-    }:
-    stdenv.mkDerivation (attrs // {
-        name = namePrefix + name;
-        nativeBuildInputs = [];
-        inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
-        installPhase = ''
-          runHook preInstall
-
-          target=$out/share/minetest/mods/${name}
-          mkdir -p $target
-          cp -r ${src}/* $target/
-
-          runHook postInstall
-          '';
-
-        });
-      }
diff --git a/pkgs/games/minetest/packages/build-minetest-package.nix b/pkgs/games/minetest/packages/build-minetest-package.nix
new file mode 100644
index 000000000000..6ee15ddd6d3d
--- /dev/null
+++ b/pkgs/games/minetest/packages/build-minetest-package.nix
@@ -0,0 +1,42 @@
+{ lib
+, stdenv
+, unzip
+}:
+
+attrs@{
+  # "mod" (valid for modpacks too), "game", or "txp" (texture pack)
+  type ? "mod",
+  # The technical name of the package (eg. "minetest_game")
+  technical_name ? attrs.pname,
+  src,
+  nativeBuildInputs ? [],
+  dontConfigure ? true,
+  dontBuild ? true,
+  ...
+}:
+
+let
+  typeLocations = {mod = "mods"; game = "games"; txp = "textures";};
+  targetDirectory =
+    typeLocations."${type}" or (abort (
+      "Unknown minetest package type ${type}. " +
+      "Valid types are: ${toString (lib.attrNames typeLocations)}"));
+
+in stdenv.mkDerivation (attrs // {
+  nativeBuildInputs = [
+    # The standard archive format for minetest content is zip
+    unzip
+  ] ++ nativeBuildInputs;
+
+  inherit dontConfigure dontBuild;
+
+  installPhase = ''
+    runHook preInstall
+
+    target=$out/share/minetest/${targetDirectory}/${technical_name}
+    mkdir -p $target
+    cp -r . $target
+
+    runHook postInstall
+  '';
+})
diff --git a/pkgs/games/minetest/packages/contentdb/README.md b/pkgs/games/minetest/packages/contentdb/README.md
new file mode 100644
index 000000000000..8320d14e5c13
--- /dev/null
+++ b/pkgs/games/minetest/packages/contentdb/README.md
@@ -0,0 +1,35 @@
+# Minetest ContentDB packages
+
+This directory contains a package set of [Minetest](https://minetest.net)
+packages generated from [ContentDB](https://content.minetest.net).
+The package set is autogenerated and should not be edited by hand.
+
+Maintainer: @fgaz
+
+## Updating the package set
+
+To update the package set, run:
+
+```
+$ ./maintainers/scripts/update-minetest-packages.tcl
+```
+
+To regenerate the package set from the cache without updating it, run:
+
+```
+$ ./maintainers/scripts/update-minetest-packages.tcl -offline
+```
+
+For a complete list of options, pass `-help`.
+
+Remember to also commit the cache file (`cache.tcl`): a full update takes a long
+time!
+
+## To do
+
+### Handle dependencies
+
+Minetest packages can have dependencies and optional dependencies.
+For now, ensuring that dependencies are installed is left to the user, but it'd
+be nice to automatically add them, or at least to warn the user that they are
+missing.
diff --git a/pkgs/games/minetest/packages/contentdb/default.nix b/pkgs/games/minetest/packages/contentdb/default.nix
new file mode 100644
index 000000000000..61d310c02f37
--- /dev/null
+++ b/pkgs/games/minetest/packages/contentdb/default.nix
@@ -0,0 +1,17 @@
+
+# Automatically generated with maintainers/scripts/update-minetest-packages.tcl
+# DO NOT EDIT
+
+{ lib, buildMinetestPackage, fetchurl }:
+
+let spdx = lib.listToAttrs
+  (lib.filter (attr: attr.name != null)
+    (lib.mapAttrsToList (n: l: lib.nameValuePair (l.spdxId or null) l)
+      lib.licenses));
+
+in {
+
+  # To be populated by first run of maintainers/scripts/update-minetest-packages.tcl
+
+}
+
diff --git a/pkgs/games/minetest/packages/contentdb/fetch-from-contentdb.nix b/pkgs/games/minetest/packages/contentdb/fetch-from-contentdb.nix
new file mode 100644
index 000000000000..e5fbeb5e905b
--- /dev/null
+++ b/pkgs/games/minetest/packages/contentdb/fetch-from-contentdb.nix
@@ -0,0 +1,25 @@
+{ lib
+, fetchurl
+}:
+
+{ domain ? "content.minetest.net"
+, author
+, technicalName
+, release # Numeric release id (such as 1234)
+, versionName ? toString release # Human-readable version (such as "1.2.3")
+, sha256
+}:
+
+let
+  inherit (lib.strings) sanitizeDerivationName;
+
+in (fetchurl {
+  name = "${sanitizeDerivationName author}-${sanitizeDerivationName technicalName}-${sanitizeDerivationName versionName}.zip";
+  url = "https://${domain}/packages/${author}/${technicalName}/releases/${toString release}/download/";
+  inherit sha256;
+}) // {
+  meta = {
+    homepage = "https://${domain}/packages/${author}/${technicalName}";
+    downloadPage = "https://${domain}/packages/${author}/${technicalName}/releases";
+  };
+}
diff --git a/pkgs/games/minetest/packages/default.nix b/pkgs/games/minetest/packages/default.nix
index a516d3ab5730..64ea5fa0c6b8 100644
--- a/pkgs/games/minetest/packages/default.nix
+++ b/pkgs/games/minetest/packages/default.nix
@@ -1,62 +1,9 @@
-{ pkgs ? import <nixpkgs> { } }:
-with pkgs;
-let buildMod = (import ./build-minetest-mod.nix { inherit stdenv; }).buildMinetestMod;
-in
-{
-
-  creaturaMod = buildMod {
-    pname = "creatura";
-    src = fetchTarball {
-      url = "https://github.com/ElCeejo/creatura/tarball/ce14c859249fa62d52fe54fcec297150ef159000";
-      sha256 = "1hxhgh5m0b0v2fv89z63ajgc48i41fv10p5il5zg43qjsqcbjlf6";
-    };
-  };
-
-  animaliaMod = buildMod {
-    pname = "animalia";
-    src = fetchFromGitHub {
-      owner = "ElCeejo";
-      repo = "animalia";
-      rev = "325dc1609ac2dc3b6d07dd4a2344380f9667c199";
-      sha256 = "0hpxws26bzx2d3vdi9555yv48lvbvyanq76jxpzrc6k5jvvhzqgp";
-    };
-  };
+{ callPackage
+}:
 
-  zombiesMod = buildMod {
-    pname = "zombies";
-    src = fetchGit {
-      url = "https://github.com/minetest-mods/zombies.git";
-      rev = "0e633a5b1c7174e73c57cb2cdd676470eab9d627";
-    };
-  };
-  cityscapeMod = buildMod {
-    pname = "cityscape";
-    src = fetchGit {
-      url = "https://github.com/duane-r/cityscape.git";
-      rev = "06009a08044bc93798ed388b44d65d1ce96a8e2f";
-    };
-  };
-  whitelistMod = buildMod {
-    pname = "whitelist";
-    src = fetchGit {
-      url = "https://github.com/ShadowNinja/whitelist.git";
-      rev = "041737f01989ccdfa200e5eaa78547fd4bf12f2d";
-    };
-  };
-
-  draconisMod = buildMod {
-    pname = "draconis";
-    src = fetchTarball {
-      url = "https://github.com/ElCeejo/draconis/tarball/dca26827e70171eb7a0e7c59058b52768daa0ef6";
-      sha256 = "0mlx0qib6qyana272wn43mwhgdgyakn1n7xjqbnm1gizzf8i101i";
-    };
-  };
-
-  wieldedLightMod = buildMod {
-    pname = "wielded_light";
-    src = fetchGit {
-      url = "https://github.com/minetest-mods/wielded_light.git";
-      rev = "b5236562af9772dff8522fe2bda5b5f738e81b88";
-    };
-  };
+{
+  buildMinetestPackage = callPackage ./build-minetest-package.nix { };
+  contentDB = callPackage ./contentdb { };
+  extraPackages = callPackage ./extra-packages.nix { };
+  fetchFromContentDB = callPackage ./contentdb/fetch-from-contentdb.nix { };
 }
diff --git a/pkgs/games/minetest/packages/extra-packages.nix b/pkgs/games/minetest/packages/extra-packages.nix
new file mode 100644
index 000000000000..1ba4b45438d6
--- /dev/null
+++ b/pkgs/games/minetest/packages/extra-packages.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildMinetestPackage
+, fetchgit
+, fetchurl
+, fetchzip
+, fetchFromGitHub
+}:
+{
+
+  luacmd = buildMinetestPackage rec {
+    type = "mod";
+    pname = "luacmd";
+    version = "1.2";
+    src = fetchFromGitHub {
+      owner = "prestidigitator";
+      repo = "minetest-mod-luacmd";
+      rev = version;
+      hash = "sha256-WV19m8p6SwTKjDC7+N+EPW7hz6xg+inxIFkJOetY9x8=";
+    };
+    meta = with lib; {
+      description = "Provides a /lua command for executing Lua code right from the game console";
+      license = licenses.wtfpl;
+      maintainers = with maintainers; [ fgaz ];
+    };
+  };
+
+  zombies = buildMinetestPackage {
+    pname = "zombies";
+    version = "unstable-2016-03-15";
+    src = fetchFromGitHub {
+      owner = "minetest-mods";
+      repo = "zombies";
+      rev = "0e633a5b1c7174e73c57cb2cdd676470eab9d627";
+      hash = "sha256-hXJIYMNz1U423qvtRT43NsdsAJsdIyHkt8rAFVnbxGE=";
+    };
+    meta = with lib; {
+      description = "Zombies based on TenPlus1's Mob API";
+      license = licenses.mit;
+      maintainers = with maintainers; [ hllizi ];
+    };
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 973bf09fc86b..38217729e2b4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34027,14 +34027,10 @@ with pkgs;
   minetestclient = minetestclient_5;
   minetestserver = minetestserver_5;
 
-  minetest-mods = callPackage ../games/minetest/mods { };
-
-  minetestWithMods = import ../games/minetest/minetest-with-mods.nix
-                                pkgs
-                                {
-                                    inherit minetest-mods;
-                                    inherit minetest;
-                                  };
+  minetestPackages = dontRecurseIntoAttrs (import ../games/minetest/packages {
+    callPackage = newScope minetestPackages;
+  });
+  minetestWithPackages = callPackage ../games/minetest/minetest-with-packages.nix { };
 
   mnemosyne = callPackage ../games/mnemosyne {
     python = python3;
