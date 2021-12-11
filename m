From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multimc: unstable-2021-09-08 -> 0.6.14
Date: Sat, 11 Dec 2021 18:18:08 +0000
Message-ID: <150285.patch.72239eda67bf@nixpkgs.nixlore.dev>
In-Reply-To: <150285@nixpkgs.nixlore.dev>
References: <150285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150285/commits/72239eda67bfbd3d078e4dd4cf24e772d826d689
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2205.section.xml | 14 +++++++
 .../manual/release-notes/rl-2205.section.md   |  2 +
 pkgs/games/multimc/default.nix                | 37 ++++++++++++++-----
 3 files changed, 43 insertions(+), 10 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index d5e3190bf288..06c799c33bb4 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -122,6 +122,20 @@
           <literal>virtualisation.docker.daemon.settings</literal>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          MultiMC versions 0.6.14 and later are <quote>Debranded</quote>
+          and the launcher now refers to itself as
+          <quote>DevLauncher</quote>. This change affects the data
+          folder where game instances and other save and configuration
+          files are stored. Users with existing installations should
+          rename <literal>~/.local/share/multimc</literal> to
+          <literal>~/.local/share/DevLauncher</literal>. The main config
+          file’s path has also moved from
+          <literal>~/.local/share/multimc/multimc.cfg</literal> to
+          <literal>~/.local/share/DevLauncher/devlauncher.cfg</literal>.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
   <section xml:id="sec-release-22.05-notable-changes">
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 98709455ae74..325cd1527591 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -45,6 +45,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - If you previously used `/etc/docker/daemon.json`, you need to incorporate the changes into the new option `virtualisation.docker.daemon.settings`.
 
+- MultiMC versions 0.6.14 and later are "Debranded" and the launcher now refers to itself as "DevLauncher". This change affects the data folder where game instances and other save and configuration files are stored. Users with existing installations should rename `~/.local/share/multimc` to `~/.local/share/DevLauncher`. The main config file's path has also moved from `~/.local/share/multimc/multimc.cfg` to `~/.local/share/DevLauncher/devlauncher.cfg`.
+
 ## Other Notable Changes {#sec-release-22.05-notable-changes}
 
 - The option [services.redis.servers](#opt-services.redis.servers) was added
diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
index 732a66ef8b41..b82ed1ea7ec1 100644
--- a/pkgs/games/multimc/default.nix
+++ b/pkgs/games/multimc/default.nix
@@ -1,15 +1,15 @@
-{ lib, mkDerivation, fetchFromGitHub, cmake, jdk8, jdk, zlib, file, makeWrapper, xorg, libpulseaudio, qtbase, libGL, msaClientID ? "" }:
+{ lib, mkDerivation, makeDesktopItem, fetchFromGitHub, cmake, jdk8, jdk, zlib, file, makeWrapper, xorg, libpulseaudio, qtbase, libGL, msaClientID ? "" }:
 
 let
   libpath = with xorg; lib.makeLibraryPath [ libX11 libXext libXcursor libXrandr libXxf86vm libpulseaudio libGL ];
 in mkDerivation rec {
   pname = "multimc";
-  version = "unstable-2021-09-08";
+  version = "0.6.14";
   src = fetchFromGitHub {
     owner = "MultiMC";
-    repo = "MultiMC5";
-    rev = "e2355eb276bf355ca4acf526a0f3cc390aa88f8b";
-    sha256 = "3G9QPoAbC+uVfUYR0Kq6hnxl9c2mvCzIEYGjwfarQJ8=";
+    repo = "Launcher";
+    rev = "0.6.14";
+    sha256 = "sha256-7tM+z35dtUIN/UioJ7zTP8kdRKlTJIrWRkA08B8ci3A=";
     fetchSubmodules = true;
   };
   nativeBuildInputs = [ cmake file makeWrapper ];
@@ -28,16 +28,33 @@ in mkDerivation rec {
       --replace 'QString MSAClientID = "";' 'QString MSAClientID = "${msaClientID}";'
   '';
 
-  cmakeFlags = [ "-DMultiMC_LAYOUT=lin-system" ];
+  cmakeFlags = [ "-DLauncher_LAYOUT=lin-nodeps" ];
+
+  desktopItem = makeDesktopItem {
+    name = "multimc";
+    desktopName = "MultiMC";
+    genericName = "Minecraft Launcher";
+    comment = "Free, open source launcher and instance manager for Minecraft.";
+    icon = "launcher";
+    exec = "DevLauncher";
+    categories = "Game";
+    terminal = "false";
+  };
+
+  preFixup = ''
+    mkdir -p $out/lib
+    mv $out/bin/*.so $out/lib/
+  '';
 
   postInstall = ''
-    install -Dm644 ../launcher/resources/multimc/scalable/multimc.svg $out/share/pixmaps/multimc.svg
-    install -Dm755 ../launcher/package/linux/multimc.desktop $out/share/applications/multimc.desktop
+    install -Dm644 ../launcher/resources/multimc/scalable/launcher.svg $out/share/pixmaps/multimc.svg
+    install -Dm755 ${desktopItem}/share/applications/multimc.desktop $out/share/applications/multimc.desktop
 
     # xorg.xrandr needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
-    wrapProgram $out/bin/multimc \
+    wrapProgram $out/bin/DevLauncher \
       --set GAME_LIBRARY_PATH /run/opengl-driver/lib:${libpath} \
-      --prefix PATH : ${lib.makeBinPath [ xorg.xrandr ]}
+      --prefix PATH : ${lib.makeBinPath [ xorg.xrandr ]} \
+      --add-flags '-d "''${XDG_DATA_HOME-$HOME/.local/share}/DevLauncher"'
   '';
 
   meta = with lib; {
