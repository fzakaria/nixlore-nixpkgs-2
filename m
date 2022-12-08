From: "baduhai" <baduhai@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emulationstation-de: init at 1.2.6
Date: Thu, 08 Dec 2022 14:50:47 +0000
Message-ID: <205140.patch.d9fe904a1453@nixpkgs.nixlore.dev>
In-Reply-To: <205140@nixpkgs.nixlore.dev>
References: <205140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205140/commits/d9fe904a1453be78e0d53543a414c108738f06e3
X-GitHub-Login: baduhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/emulationstation-de/default.nix | 28 +++++++++++++++++++
 .../emulationstation-de/es-find-rules.patch   | 20 +++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 50 insertions(+)
 create mode 100644 pkgs/applications/emulators/emulationstation-de/default.nix
 create mode 100644 pkgs/applications/emulators/emulationstation-de/es-find-rules.patch

diff --git a/pkgs/applications/emulators/emulationstation-de/default.nix b/pkgs/applications/emulators/emulationstation-de/default.nix
new file mode 100644
index 000000000000..d051f2716944
--- /dev/null
+++ b/pkgs/applications/emulators/emulationstation-de/default.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, fetchFromGitLab, cmake, SDL2, curl, ffmpeg, pugixml, pkgconf, freetype, freeimage, alsa-lib }:
+
+stdenv.mkDerivation rec{
+  pname = "emulationstation-de";
+  version = "1.2.6";
+
+  src = fetchFromGitLab {
+    owner  = "es-de";
+    repo   = "emulationstation-de";
+    rev    = "v${version}";
+    sha256 = "BiQnHtcKheEhwp0KKy9BCDIuZuAjmS8tWNyNw4nl5Fk=";
+  };
+
+  patches = [ ./es-find-rules.patch ];
+
+  nativeBuildInputs = [ cmake pkgconf ];
+
+  buildInputs = [ SDL2 curl ffmpeg pugixml freetype freeimage alsa-lib ];
+
+  meta = with lib; {
+    description = "A frontend for browsing and launching games from your multi-platform game collection.";
+    homepage    = "https://es-de.org/";
+    license = licenses.mit;
+    platforms   = lib.platforms.linux;
+    maintainers = with maintainers; [ baduhai ];
+    changelog = "https://gitlab.com/es-de/emulationstation-de/-/tags/v${version}";
+  };
+}
diff --git a/pkgs/applications/emulators/emulationstation-de/es-find-rules.patch b/pkgs/applications/emulators/emulationstation-de/es-find-rules.patch
new file mode 100644
index 000000000000..2c538a51e581
--- /dev/null
+++ b/pkgs/applications/emulators/emulationstation-de/es-find-rules.patch
@@ -0,0 +1,20 @@
+diff --git a/resources/systems/unix/es_find_rules.xml b/resources/systems/unix/es_find_rules.xml
+index 3616bb79..bd08a931 100644
+--- a/resources/systems/unix/es_find_rules.xml
++++ b/resources/systems/unix/es_find_rules.xml
+@@ -40,6 +40,8 @@
+             <entry>/usr/local/lib/libretro</entry>
+             <!-- NetBSD repository -->
+             <entry>/usr/pkg/lib/libretro</entry>
++            <!-- NixOS and nixpkgs repository -->
++            <entry>/run/current-system/sw/lib/retroarch/cores</entry>
+         </rule>
+     </core>
+     <emulator name="ATARI800">
+@@ -554,4 +556,4 @@
+             <entry>~/bin/yuzu*.AppImage</entry>
+         </rule>
+     </emulator>
+-</ruleList>
+\ No newline at end of file
++</ruleList>
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5b66dd4bc25..054570090d67 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1975,6 +1975,8 @@ with pkgs;
 
   emulationstation = callPackage ../applications/emulators/emulationstation { };
 
+  emulationstation-de = callPackage ../applications/emulators/emulationstation-de { };
+
   fceux = callPackage ../applications/emulators/fceux {
     lua = lua5_1;
     inherit (libsForQt5) wrapQtAppsHook;
