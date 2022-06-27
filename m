From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/24] mc: move to applications/file-managers
Date: Mon, 27 Jun 2022 03:17:55 +0000
Message-ID: <179279.patch.13d788ff9566@nixpkgs.nixlore.dev>
In-Reply-To: <179279@nixpkgs.nixlore.dev>
References: <179279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179279/commits/13d788ff956628ecb481787470d8bf10a95221b4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/file-managers/mc/default.nix | 96 +++++++++++++++++++
 pkgs/tools/misc/mc/default.nix                | 96 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 97 insertions(+), 97 deletions(-)
 create mode 100644 pkgs/applications/file-managers/mc/default.nix
 delete mode 100644 pkgs/tools/misc/mc/default.nix

diff --git a/pkgs/applications/file-managers/mc/default.nix b/pkgs/applications/file-managers/mc/default.nix
new file mode 100644
index 000000000000..6f80c2c5e928
--- /dev/null
+++ b/pkgs/applications/file-managers/mc/default.nix
@@ -0,0 +1,96 @@
+{ lib, stdenv
+, fetchurl
+, pkg-config
+, glib
+, gpm
+, file
+, e2fsprogs
+, libX11
+, libICE
+, perl
+, zip
+, unzip
+, gettext
+, slang
+, libssh2
+, openssl
+, coreutils
+, autoreconfHook
+, autoSignDarwinBinariesHook
+
+# updater only
+, writeScript
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mc";
+  version = "4.8.28";
+
+  src = fetchurl {
+    url = "https://www.midnight-commander.org/downloads/${pname}-${version}.tar.xz";
+    sha256 = "sha256-6ZTZvppxcumsSkrWIQeSH2qjEuZosFbf5bi867r1OAM=";
+  };
+
+  nativeBuildInputs = [ pkg-config autoreconfHook unzip ]
+    # The preFixup hook rewrites the binary, which invaliates the code
+    # signature. Add the fixup hook to sign the output.
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+      autoSignDarwinBinariesHook
+    ];
+
+  buildInputs = [
+    file
+    gettext
+    glib
+    libICE
+    libX11
+    libssh2
+    openssl
+    slang
+    zip
+  ] ++ lib.optionals (!stdenv.isDarwin) [ e2fsprogs gpm ];
+
+  enableParallelBuilding = true;
+
+  configureFlags = [ "PERL=${perl}/bin/perl" ];
+
+  postPatch = ''
+    substituteInPlace src/filemanager/ext.c \
+      --replace /bin/rm ${coreutils}/bin/rm
+
+    substituteInPlace misc/ext.d/misc.sh.in \
+      --replace /bin/cat ${coreutils}/bin/cat
+  '';
+
+  preFixup = ''
+    # remove unwanted build-dependency references
+    sed -i -e "s!PKG_CONFIG_PATH=''${PKG_CONFIG_PATH}!PKG_CONFIG_PATH=$(echo "$PKG_CONFIG_PATH" | sed -e 's/./0/g')!" $out/bin/mc
+  '';
+
+  postFixup = lib.optionalString (!stdenv.isDarwin) ''
+    # libX11.so is loaded dynamically so autopatch doesn't detect it
+    patchelf \
+      --add-needed ${libX11}/lib/libX11.so \
+      $out/bin/mc
+  '';
+
+  passthru.updateScript = writeScript "update-mc" ''
+   #!/usr/bin/env nix-shell
+   #!nix-shell -i bash -p curl pcre common-updater-scripts
+
+   set -eu -o pipefail
+
+   # Expect the text in format of "Current version is: 4.8.27; ...".
+   new_version="$(curl -s https://midnight-commander.org/ | pcregrep -o1 'Current version is: (([0-9]+\.?)+);')"
+   update-source-version mc "$new_version"
+ '';
+
+  meta = with lib; {
+    description = "File Manager and User Shell for the GNU Project";
+    downloadPage = "https://www.midnight-commander.org/downloads/";
+    homepage = "https://www.midnight-commander.org";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ sander ];
+    platforms = with platforms; linux ++ darwin;
+  };
+}
diff --git a/pkgs/tools/misc/mc/default.nix b/pkgs/tools/misc/mc/default.nix
deleted file mode 100644
index 6f80c2c5e928..000000000000
--- a/pkgs/tools/misc/mc/default.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{ lib, stdenv
-, fetchurl
-, pkg-config
-, glib
-, gpm
-, file
-, e2fsprogs
-, libX11
-, libICE
-, perl
-, zip
-, unzip
-, gettext
-, slang
-, libssh2
-, openssl
-, coreutils
-, autoreconfHook
-, autoSignDarwinBinariesHook
-
-# updater only
-, writeScript
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mc";
-  version = "4.8.28";
-
-  src = fetchurl {
-    url = "https://www.midnight-commander.org/downloads/${pname}-${version}.tar.xz";
-    sha256 = "sha256-6ZTZvppxcumsSkrWIQeSH2qjEuZosFbf5bi867r1OAM=";
-  };
-
-  nativeBuildInputs = [ pkg-config autoreconfHook unzip ]
-    # The preFixup hook rewrites the binary, which invaliates the code
-    # signature. Add the fixup hook to sign the output.
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-      autoSignDarwinBinariesHook
-    ];
-
-  buildInputs = [
-    file
-    gettext
-    glib
-    libICE
-    libX11
-    libssh2
-    openssl
-    slang
-    zip
-  ] ++ lib.optionals (!stdenv.isDarwin) [ e2fsprogs gpm ];
-
-  enableParallelBuilding = true;
-
-  configureFlags = [ "PERL=${perl}/bin/perl" ];
-
-  postPatch = ''
-    substituteInPlace src/filemanager/ext.c \
-      --replace /bin/rm ${coreutils}/bin/rm
-
-    substituteInPlace misc/ext.d/misc.sh.in \
-      --replace /bin/cat ${coreutils}/bin/cat
-  '';
-
-  preFixup = ''
-    # remove unwanted build-dependency references
-    sed -i -e "s!PKG_CONFIG_PATH=''${PKG_CONFIG_PATH}!PKG_CONFIG_PATH=$(echo "$PKG_CONFIG_PATH" | sed -e 's/./0/g')!" $out/bin/mc
-  '';
-
-  postFixup = lib.optionalString (!stdenv.isDarwin) ''
-    # libX11.so is loaded dynamically so autopatch doesn't detect it
-    patchelf \
-      --add-needed ${libX11}/lib/libX11.so \
-      $out/bin/mc
-  '';
-
-  passthru.updateScript = writeScript "update-mc" ''
-   #!/usr/bin/env nix-shell
-   #!nix-shell -i bash -p curl pcre common-updater-scripts
-
-   set -eu -o pipefail
-
-   # Expect the text in format of "Current version is: 4.8.27; ...".
-   new_version="$(curl -s https://midnight-commander.org/ | pcregrep -o1 'Current version is: (([0-9]+\.?)+);')"
-   update-source-version mc "$new_version"
- '';
-
-  meta = with lib; {
-    description = "File Manager and User Shell for the GNU Project";
-    downloadPage = "https://www.midnight-commander.org/downloads/";
-    homepage = "https://www.midnight-commander.org";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ sander ];
-    platforms = with platforms; linux ++ darwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24ff767786b1..da41d52b4d3c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8399,7 +8399,7 @@ with pkgs;
 
   mbutil = python3Packages.callPackage ../applications/misc/mbutil { };
 
-  mc = callPackage ../tools/misc/mc {
+  mc = callPackage ../applications/file-managers/mc {
     inherit (darwin) autoSignDarwinBinariesHook;
   };
 
