From: "Emil \"AngryAnt\" Johansen" <git@eej.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] review fixes
Date: Wed, 20 Jul 2022 11:16:00 +0000
Message-ID: <182196.patch.41b32f6abae0@nixpkgs.nixlore.dev>
In-Reply-To: <182196@nixpkgs.nixlore.dev>
References: <182196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182196/commits/41b32f6abae084e4b7bb62930a41f97221c368a7
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  10 +-
 .../misc/avalonia-ilspy/default.nix           | 101 ++++++++++++++++++
 pkgs/applications/misc/ilspy/default.nix      |  99 -----------------
 pkgs/top-level/all-packages.nix               |   2 +-
 4 files changed, 107 insertions(+), 105 deletions(-)
 create mode 100644 pkgs/applications/misc/avalonia-ilspy/default.nix
 delete mode 100644 pkgs/applications/misc/ilspy/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 915c10bcd4a8..240c1b0eb3ec 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -847,11 +847,11 @@
   };
   AngryAnt = {
     name = "Emil Johansen";
-  	email = "git@eej.dk";
-  	matrix = "@angryant:envs.net";
-  	github = "AngryAnt";
-  	githubId = "102513";
-  	keys = [{
+    email = "git@eej.dk";
+    matrix = "@angryant:envs.net";
+    github = "AngryAnt";
+    githubId = 102513;
+    keys = [{
       fingerprint = "B7B7 582E 564E 789B FCB8  71AB 0C6D FE2F B234 534A";
     }];
   };
diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
new file mode 100644
index 000000000000..7e902d09e697
--- /dev/null
+++ b/pkgs/applications/misc/avalonia-ilspy/default.nix
@@ -0,0 +1,101 @@
+{ lib
+, stdenv
+
+, fetchzip
+, unzip
+, autoPatchelfHook
+, makeWrapper
+, makeDesktopItem
+, copyDesktopItems
+
+, lttng-ust
+, libkrb5
+, zlib
+, fontconfig
+
+, openssl_1_1
+, libX11
+, libICE
+, libSM
+, icu
+}:
+stdenv.mkDerivation rec {
+  pname = "avalonia-ilspy";
+  version = "7.2-rc";
+
+  src = fetchzip {
+    url = "https://github.com/icsharpcode/AvaloniaILSpy/releases/download/v${version}/Linux.x64.Release.zip";
+    sha256 = "1crf0ng4l6x70wjlz3r6qw8l166gd52ys11j7ilb4nyy3mkjxk11";
+  };
+
+  nativeBuildInputs = [
+    unzip
+    autoPatchelfHook
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+    lttng-ust
+    libkrb5
+    zlib
+    fontconfig
+  ];
+
+  libraryPath = lib.makeLibraryPath [
+    openssl_1_1
+    libX11
+    libICE
+    libSM
+    icu
+  ];
+
+  unpackPhase = ''
+    unzip -qq $src/ILSpy-linux-x64-Release.zip
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/lib $out/share/icons/hicolor/scalable/apps
+    cp -r artifacts/linux-x64/* $out/lib
+    ln -s $out/lib/Images/ILSpy.png $out/share/icons/hicolor/scalable/apps/ILSpy.png
+
+    chmod +x $out/lib/ILSpy
+    wrapProgram $out/lib/ILSpy --prefix LD_LIBRARY_PATH : ${libraryPath}
+    mv $out/lib/ILSpy $out/bin
+
+    runHook postInstall
+  '';
+
+  # dotnet runtime requirements
+  preFixup = ''
+    patchelf --replace-needed liblttng-ust.so.0 liblttng-ust.so $out/lib/libcoreclrtraceptprovider.so
+  '';
+  dontStrip = true;
+
+  desktopItem = makeDesktopItem {
+    name = "ILSpy";
+    desktopName = "ILSpy";
+    exec = "ILSpy";
+    icon = "ILSpy";
+    comment = ".NET assembly browser and decompiler";
+    categories = [
+      "Development"
+    ];
+    keywords = [
+      ".net"
+      "il"
+      "assembly"
+    ];
+  };
+
+  meta = with lib; {
+    description = ".NET assembly browser and decompiler";
+    homepage = "https://github.com/icsharpcode/AvaloniaILSpy";
+    license = licenses.mit;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ AngryAnt ];
+  };
+}
diff --git a/pkgs/applications/misc/ilspy/default.nix b/pkgs/applications/misc/ilspy/default.nix
deleted file mode 100644
index 56f950c9ebca..000000000000
--- a/pkgs/applications/misc/ilspy/default.nix
+++ /dev/null
@@ -1,99 +0,0 @@
-{ lib
-, stdenv
-, pkgs
-
-, fetchzip
-, unzip
-, autoPatchelfHook
-, makeWrapper
-, makeDesktopItem
-
-#, stdenv.cc.cc.lib
-, lttng-ust
-, libkrb5
-, zlib
-, fontconfig
-
-, openssl_1_1
-, xorg
-, libX11
-, libICE
-, libSM
-, icu
-}:
-stdenv.mkDerivation rec {
-  pname = "ILSpy";
-  version = "7.2-rc";
-  description = ".NET assembly browser and decompiler.";
-
-  owner = "icsharpcode";
-  repo = "AvaloniaILSpy";
-
-  src = fetchzip {
-    url = "https://github.com/${owner}/${repo}/releases/download/v${version}/Linux.x64.Release.zip";
-    sha256 = "sha256:1crf0ng4l6x70wjlz3r6qw8l166gd52ys11j7ilb4nyy3mkjxk11";
-  };
-
-  nativeBuildInputs = [
-    unzip
-    autoPatchelfHook
-    makeWrapper
-  ];
-
-  buildInputs = [
-    stdenv.cc.cc.lib
-    lttng-ust
-    libkrb5 
-    zlib
-    fontconfig
-  ];
-
-  libraryPath = lib.makeLibraryPath [
-    openssl_1_1
-    libX11
-    libICE
-    libSM
-    icu
-  ];
-
-  unpackPhase = ''unzip -qq ${src}/ILSpy-linux-x64-Release.zip'';
-
-  installPhase = ''
-    mkdir -p $out/bin $out/lib $out/share/icons/hicolor/scalable/apps
-    cp -r artifacts/linux-x64/** $out/lib
-    cp -r $desktopItem/share/applications $out/share
-    ln -s $out/lib/Images/ILSpy.png $out/share/icons/hicolor/scalable/apps/${pname}.png
-
-    chmod +x $out/lib/${pname}
-    wrapProgram $out/lib/${pname} --prefix LD_LIBRARY_PATH : ${libraryPath}
-    mv $out/lib/${pname} $out/bin
-  '';
-
-  # dotnet runtime requirements
-  preFixup = ''patchelf --replace-needed liblttng-ust.so.0 liblttng-ust.so $out/lib/libcoreclrtraceptprovider.so'';
-  dontStrip = true;
-
-  desktopItem = makeDesktopItem {
-    name = pname;
-    desktopName = pname;
-    exec = pname;
-    icon = pname;
-    comment = description;
-    categories = [
-      "Development"
-    ];
-    keywords = [
-      ".net"
-      "il"
-      "assembly"
-    ];
-  };
-
-  meta = with lib; {
-    description = description;
-    homepage = "https://github.com/${owner}/${repo}";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = with lib.maintainers; [ AngryAnt ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7aea992cd37f..3da50f1812f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27870,7 +27870,7 @@ with pkgs;
     texinfo = texinfo6_7; # Uses @setcontentsaftertitlepage, removed in 6.8.
   };
 
-  ilspy = callPackage ../applications/misc/ilspy { };
+  avalonia-ilspy = callPackage ../applications/misc/avalonia-ilspy { };
 
   imag = callPackage ../applications/misc/imag {
     inherit (darwin.apple_sdk.frameworks) Security;
