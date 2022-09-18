From: "Brendon Boldt" <brendon.mb@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cool-retro-term: 1.1.1 -> 1.2.0
Date: Sun, 18 Sep 2022 18:10:43 +0000
Message-ID: <191829.patch.d33d55c2b2c0@nixpkgs.nixlore.dev>
In-Reply-To: <191829@nixpkgs.nixlore.dev>
References: <191829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191829/commits/d33d55c2b2c0fb3619af04bfb490269c37f664a6
X-GitHub-Login: brendon-boldt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cool-retro-term/default.nix                | 18 +++++++++++-------
 .../use-system-qmltermwidget.patch             | 12 ++++++++++++
 2 files changed, 23 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/applications/terminal-emulators/cool-retro-term/use-system-qmltermwidget.patch

diff --git a/pkgs/applications/terminal-emulators/cool-retro-term/default.nix b/pkgs/applications/terminal-emulators/cool-retro-term/default.nix
index 4243502e7fe9..f7acf40b9c01 100644
--- a/pkgs/applications/terminal-emulators/cool-retro-term/default.nix
+++ b/pkgs/applications/terminal-emulators/cool-retro-term/default.nix
@@ -1,22 +1,26 @@
 { lib, stdenv, fetchFromGitHub, mkDerivation, qtbase, qtquick1, qmltermwidget
-, qtquickcontrols, qtgraphicaleffects, qmake, nixosTests }:
+, qtquickcontrols, qtquickcontrols2, qtgraphicaleffects, qmake, nixosTests }:
 
 mkDerivation rec {
-  version = "1.1.1";
   pname = "cool-retro-term";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "Swordfish90";
     repo = "cool-retro-term";
     rev = version;
-    sha256 = "0mird4k88ml6y61hky2jynrjmnxl849fvhsr5jfdlnv0i7r5vwi5";
+    sha256 = "PewHLVmo+RTBHIQ/y2FBkgXsIvujYd7u56JdFC10B4c=";
   };
 
-  patchPhase = ''
-    sed -i -e '/qmltermwidget/d' cool-retro-term.pro
-  '';
+  patches = [ ./use-system-qmltermwidget.patch ];
 
-  buildInputs = [ qtbase qtquick1 qmltermwidget qtquickcontrols qtgraphicaleffects ];
+  buildInputs = [
+    qtbase
+    qtquick1
+    qmltermwidget
+    qtquickcontrols2
+    qtgraphicaleffects
+  ] ++ lib.optional stdenv.isDarwin qtquickcontrols;
   nativeBuildInputs = [ qmake ];
 
   installFlags = [ "INSTALL_ROOT=$(out)" ];
diff --git a/pkgs/applications/terminal-emulators/cool-retro-term/use-system-qmltermwidget.patch b/pkgs/applications/terminal-emulators/cool-retro-term/use-system-qmltermwidget.patch
new file mode 100644
index 000000000000..64b9b1b61ba2
--- /dev/null
+++ b/pkgs/applications/terminal-emulators/cool-retro-term/use-system-qmltermwidget.patch
@@ -0,0 +1,12 @@
+diff --git a/cool-retro-term.pro b/cool-retro-term.pro
+index 851f0b4..b24c473 100644
+--- a/cool-retro-term.pro
++++ b/cool-retro-term.pro
+@@ -2,7 +2,6 @@ TEMPLATE = subdirs
+ 
+ CONFIG += ordered
+ 
+-SUBDIRS += qmltermwidget
+ SUBDIRS += app
+ 
+ desktop.files += cool-retro-term.desktop
