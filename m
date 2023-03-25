From: "t-gebauer" <t-gebauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjfx: fix withWebKit
Date: Sat, 25 Mar 2023 00:07:28 +0000
Message-ID: <222971.patch.9dbcdd82da64@nixpkgs.nixlore.dev>
In-Reply-To: <222971@nixpkgs.nixlore.dev>
References: <222971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222971/commits/9dbcdd82da640e2ba281d6f3fe0c076c646bffb8
X-GitHub-Login: t-gebauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/openjdk/openjfx/11.nix          | 31 +++++++++++++++++--
 .../compilers/openjdk/openjfx/17.nix          | 31 +++++++++++++++++--
 .../compilers/openjdk/openjfx/19.nix          | 31 +++++++++++++++++--
 3 files changed, 87 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/openjfx/11.nix b/pkgs/development/compilers/openjdk/openjfx/11.nix
index d5ec912bfed6..4677fdf77e46 100644
--- a/pkgs/development/compilers/openjdk/openjfx/11.nix
+++ b/pkgs/development/compilers/openjdk/openjfx/11.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, writeText, gradle_7, pkg-config, perl, cmake
+{ stdenv, lib, fetchFromGitHub, fetchurl, writeText, gradle_7, pkg-config, perl, cmake
 , gperf, gtk2, gtk3, libXtst, libXxf86vm, glib, alsa-lib, ffmpeg_4-headless, python3, ruby, icu68
 , openjdk11-bootstrap
 , withMedia ? true
@@ -70,6 +70,14 @@ let
     outputHash = "sha256-syceJMUEknBDCHK8eGs6rUU3IQn+HnQfURfCrDxYPa9=";
   };
 
+  # ICU data file.
+  # The Gradle build copies this file to the WebKit binary dir, where the WebKit build expects to unzip it.
+  icuDataVersion = s: "71" + s + "1";
+  icuDataZip = fetchurl {
+    url = "https://github.com/unicode-org/icu/releases/download/release-${icuDataVersion "-"}/icu4c-${icuDataVersion "_"}-data-bin-l.zip";
+    sha256 = "sha256-pVWIy0BkICsthA5mxhR9SJQHleMNnaEcGl/AaLi5qZM=";
+  };
+
 in makePackage {
   pname = "openjfx-modular-sdk";
 
@@ -83,7 +91,26 @@ in makePackage {
     substituteInPlace build.gradle \
       --replace 'mavenCentral()' 'mavenLocal(); maven { url uri("${deps}") }' \
       --replace 'name: SWT_FILE_NAME' "files('$swtJar')"
-  '';
+  '' +
+  (if withWebKit then ''
+    # Verify that we are supplying the correct ICU version
+    if ! requiredVersion="$(grep -Po 'defineProperty\("icuVersion", "\K.+(?="\))' build.gradle)"; then
+      echo >&2 "Error: Cannot find required ICU version"
+      exit 1
+    fi
+    providedVersion="${icuDataVersion "."}"
+    if [ "$requiredVersion" != "$providedVersion" ]; then
+      echo >&2 "Error: ICU version mismatch"
+      echo >&2 "  Required: $requiredVersion"
+      echo >&2 "  Provided: $providedVersion"
+      exit 1
+    fi
+    # Providing with a file name matching `icu4c-*.zip`
+    icuZip="$(pwd)/icu4c-data-bin-l.zip"
+    ln -s ${icuDataZip} "$icuZip"
+    substituteInPlace build.gradle \
+      --replace 'icu name: "icu4c-''${icuFileVersion}-data-bin-l", ext: "zip"' "icu files('$icuZip')"
+  '' else "");
 
   installPhase = ''
     cp -r build/modular-sdk $out
diff --git a/pkgs/development/compilers/openjdk/openjfx/17.nix b/pkgs/development/compilers/openjdk/openjfx/17.nix
index febbff49537b..6d215f4346fd 100644
--- a/pkgs/development/compilers/openjdk/openjfx/17.nix
+++ b/pkgs/development/compilers/openjdk/openjfx/17.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, writeText, openjdk17_headless, gradle_7
+{ stdenv, lib, fetchFromGitHub, fetchurl, writeText, openjdk17_headless, gradle_7
 , pkg-config, perl, cmake, gperf, gtk2, gtk3, libXtst, libXxf86vm, glib, alsa-lib
 , ffmpeg_4-headless, python3, ruby, icu68
 , withMedia ? true
@@ -65,6 +65,14 @@ let
     outputHash = "sha256-dV7/U5GpFxhI13smZ587C6cVE4FRNPY0zexZkYK4Yqo=";
   };
 
+  # ICU data file.
+  # The Gradle build copies this file to the WebKit binary dir, where the WebKit build expects to unzip it.
+  icuDataVersion = s: "71" + s + "1";
+  icuDataZip = fetchurl {
+    url = "https://github.com/unicode-org/icu/releases/download/release-${icuDataVersion "-"}/icu4c-${icuDataVersion "_"}-data-bin-l.zip";
+    sha256 = "sha256-pVWIy0BkICsthA5mxhR9SJQHleMNnaEcGl/AaLi5qZM=";
+  };
+
 in makePackage {
   pname = "openjfx-modular-sdk";
 
@@ -78,7 +86,26 @@ in makePackage {
     substituteInPlace build.gradle \
       --replace 'mavenCentral()' 'mavenLocal(); maven { url uri("${deps}") }' \
       --replace 'name: SWT_FILE_NAME' "files('$swtJar')"
-  '';
+  '' +
+  (if withWebKit then ''
+    # Verify that we are supplying the correct ICU version
+    if ! requiredVersion="$(grep -Po 'defineProperty\("icuVersion", "\K.+(?="\))' build.gradle)"; then
+      echo >&2 "Error: Cannot find required ICU version"
+      exit 1
+    fi
+    providedVersion="${icuDataVersion "."}"
+    if [ "$requiredVersion" != "$providedVersion" ]; then
+      echo >&2 "Error: ICU version mismatch"
+      echo >&2 "  Required: $requiredVersion"
+      echo >&2 "  Provided: $providedVersion"
+      exit 1
+    fi
+    # Providing with a file name matching `icu4c-*.zip`
+    icuZip="$(pwd)/icu4c-data-bin-l.zip"
+    ln -s ${icuDataZip} "$icuZip"
+    substituteInPlace build.gradle \
+      --replace 'icu name: "icu4c-''${icuFileVersion}-data-bin-l", ext: "zip"' "icu files('$icuZip')"
+  '' else "");
 
   installPhase = ''
     cp -r build/modular-sdk $out
diff --git a/pkgs/development/compilers/openjdk/openjfx/19.nix b/pkgs/development/compilers/openjdk/openjfx/19.nix
index bb909a31624d..6e182b49b6af 100644
--- a/pkgs/development/compilers/openjdk/openjfx/19.nix
+++ b/pkgs/development/compilers/openjdk/openjfx/19.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, fetchpatch, writeText, openjdk17_headless
+{ stdenv, lib, fetchFromGitHub, fetchurl, fetchpatch, writeText, openjdk17_headless
 , openjdk19_headless, gradle_7, pkg-config, perl, cmake, gperf, gtk2, gtk3, libXtst
 , libXxf86vm, glib, alsa-lib, ffmpeg_4, python3, ruby, icu68
 , withMedia ? true
@@ -82,6 +82,14 @@ let
     outputHash = "sha256-dV7/U5GpFxhI13smZ587C6cVE4FRNPY0zexZkYK4Yqo=";
   };
 
+  # ICU data file.
+  # The Gradle build copies this file to the WebKit binary dir, where the WebKit build expects to unzip it.
+  icuDataVersion = s: "68" + s + "2";
+  icuDataZip = fetchurl {
+    url = "https://github.com/unicode-org/icu/releases/download/release-${icuDataVersion "-"}/icu4c-${icuDataVersion "."}-data-bin-l.zip";
+    sha256 = "sha256-ieQCLBTNrskuf8j3IUQS3QLIAQzLom/O58muMP363Lw=";
+  };
+
 in makePackage {
   pname = "openjfx-modular-sdk";
 
@@ -95,7 +103,26 @@ in makePackage {
     substituteInPlace build.gradle \
       --replace 'mavenCentral()' 'mavenLocal(); maven { url uri("${deps}") }' \
       --replace 'name: SWT_FILE_NAME' "files('$swtJar')"
-  '';
+  '' +
+  (if withWebKit then ''
+    # Verify that we are supplying the correct ICU version
+    if ! requiredVersion="$(grep -Po 'defineProperty\("icuVersion", "\K.+(?="\))' build.gradle)"; then
+      echo >&2 "Error: Cannot find required ICU version"
+      exit 1
+    fi
+    providedVersion="${icuDataVersion "."}"
+    if [ "$requiredVersion" != "$providedVersion" ]; then
+      echo >&2 "Error: ICU version mismatch"
+      echo >&2 "  Required: $requiredVersion"
+      echo >&2 "  Provided: $providedVersion"
+      exit 1
+    fi
+    # Providing with a file name matching `icu4c-*.zip`
+    icuZip="$(pwd)/icu4c-data-bin-l.zip"
+    ln -s ${icuDataZip} "$icuZip"
+    substituteInPlace build.gradle \
+      --replace 'icu name: "icu4c-''${icuVersion}-data-bin-l", ext: "zip"' "icu files('$icuZip')"
+  '' else "");
 
   installPhase = ''
     cp -r build/modular-sdk $out
