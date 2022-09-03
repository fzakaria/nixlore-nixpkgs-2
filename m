From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filebot: use FHS env
Date: Sat, 03 Sep 2022 03:52:38 +0000
Message-ID: <189546.patch.867c189ae21f@nixpkgs.nixlore.dev>
In-Reply-To: <189546@nixpkgs.nixlore.dev>
References: <189546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189546/commits/867c189ae21fb0bd7e44b9caaedb9d62c7b358dd
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

filebot --mode interactive executes /bin/stty, which is not present on
NixOS. Fix this by running filebot in a FHS environment with coreutils.
Closes #188828.
---
 pkgs/applications/video/filebot/default.nix | 92 ++++++++++++---------
 1 file changed, 51 insertions(+), 41 deletions(-)

diff --git a/pkgs/applications/video/filebot/default.nix b/pkgs/applications/video/filebot/default.nix
index 45f7d099056d..25ea40fa5c96 100644
--- a/pkgs/applications/video/filebot/default.nix
+++ b/pkgs/applications/video/filebot/default.nix
@@ -1,52 +1,62 @@
 { lib, stdenv, fetchurl, openjdk17, makeWrapper, autoPatchelfHook
-, zlib, libzen, libmediainfo, curlWithGnuTls, libmms, glib
+, buildFHSUserEnv, zlib, libzen, libmediainfo, curlWithGnuTls, libmms, glib
 }:
 
-stdenv.mkDerivation rec {
-  pname = "filebot";
-  version = "4.9.6";
+let
+  filebot = stdenv.mkDerivation rec {
+    pname = "filebot";
+    version = "4.9.6";
 
-  src = fetchurl {
-    url = "https://web.archive.org/web/20220305095926/https://get.filebot.net/filebot/FileBot_${version}/FileBot_${version}-portable.tar.xz";
-    sha256 = "sha256-3j0WmmamE9KUNwjOVZvrdFH5dS/9FHSdbLfcAsOzQOo=";
-  };
-
-  unpackPhase = "tar xvf $src";
+    src = fetchurl {
+      url = "https://web.archive.org/web/20220305095926/https://get.filebot.net/filebot/FileBot_${version}/FileBot_${version}-portable.tar.xz";
+      sha256 = "sha256-3j0WmmamE9KUNwjOVZvrdFH5dS/9FHSdbLfcAsOzQOo=";
+    };
 
-  nativeBuildInputs = [ makeWrapper autoPatchelfHook ];
+    unpackPhase = "tar xvf $src";
 
-  buildInputs = [ zlib libzen libmediainfo curlWithGnuTls libmms glib ];
+    nativeBuildInputs = [ makeWrapper autoPatchelfHook ];
 
-  dontBuild = true;
-  installPhase = ''
-    mkdir -p $out/opt $out/bin
-    # Since FileBot has dependencies on relative paths between files, all required files are copied to the same location as is.
-    cp -r filebot.sh lib/ jar/ $out/opt/
-    # Filebot writes to $APP_DATA, which fails due to read-only filesystem. Using current user .local directory instead.
-    substituteInPlace $out/opt/filebot.sh \
-      --replace 'APP_DATA="$FILEBOT_HOME/data/$(id -u)"' 'APP_DATA=''${XDG_DATA_HOME:-$HOME/.local/share}/filebot/data' \
-      --replace '$FILEBOT_HOME/data/.license' '$APP_DATA/.license'
-    wrapProgram $out/opt/filebot.sh \
-      --prefix PATH : ${lib.makeBinPath [ openjdk17 ]}
-    # Expose the binary in bin to make runnable.
-    ln -s $out/opt/filebot.sh $out/bin/filebot
-  '';
+    buildInputs = [ zlib libzen libmediainfo curlWithGnuTls libmms glib ];
 
-  meta = with lib; {
-    description = "The ultimate TV and Movie Renamer";
-    longDescription = ''
-      FileBot is the ultimate tool for organizing and renaming your Movies, TV
-      Shows and Anime as well as fetching subtitles and artwork. It's smart and
-      just works.
+    dontBuild = true;
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/opt $out/bin
+      # Since FileBot has dependencies on relative paths between files, all required files are copied to the same location as is.
+      cp -r filebot.sh lib/ jar/ $out/opt/
+      # Filebot writes to $APP_DATA, which fails due to read-only filesystem. Using current user .local directory instead.
+      substituteInPlace $out/opt/filebot.sh \
+        --replace 'APP_DATA="$FILEBOT_HOME/data/$(id -u)"' 'APP_DATA=''${XDG_DATA_HOME:-$HOME/.local/share}/filebot/data' \
+        --replace '$FILEBOT_HOME/data/.license' '$APP_DATA/.license'
+      wrapProgram $out/opt/filebot.sh \
+        --prefix PATH : ${lib.makeBinPath [ openjdk17 ]}
+      # Expose the binary in bin to make runnable.
+      ln -s $out/opt/filebot.sh $out/bin/filebot
+      runHook postInstall
     '';
-    homepage = "https://filebot.net";
-    changelog = "https://www.filebot.net/forums/viewforum.php?f=7";
-    sourceProvenance = with sourceTypes; [
-      binaryBytecode
-      binaryNativeCode
-    ];
-    license = licenses.unfreeRedistributable;
-    maintainers = with maintainers; [ gleber felschr ];
-    platforms = platforms.linux;
+
+    meta = with lib; {
+      description = "The ultimate TV and Movie Renamer";
+      longDescription = ''
+        FileBot is the ultimate tool for organizing and renaming your Movies, TV
+        Shows and Anime as well as fetching subtitles and artwork. It's smart and
+        just works.
+      '';
+      homepage = "https://filebot.net";
+      changelog = "https://www.filebot.net/forums/viewforum.php?f=7";
+      sourceProvenance = with sourceTypes; [
+        binaryBytecode
+        binaryNativeCode
+      ];
+      license = licenses.unfreeRedistributable;
+      maintainers = with maintainers; [ gleber felschr ];
+      platforms = platforms.linux;
+    };
   };
+in buildFHSUserEnv {
+  inherit (filebot) name meta;
+  runScript = "${filebot.outPath}/bin/filebot";
+  extraInstallCommands = ''
+    mv $out/bin/$name $out/bin/filebot
+  '';
 }
