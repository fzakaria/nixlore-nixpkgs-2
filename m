From: "Graham Fawcett" <fawcett@uwindsor.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] candle: write user settings to ~/.config/candle, not ${candle}/bin
Date: Wed, 18 Aug 2021 05:11:16 +0000
Message-ID: <134605.patch.679e8ca84ae5@nixpkgs.nixlore.dev>
In-Reply-To: <134605@nixpkgs.nixlore.dev>
References: <134605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134605/commits/679e8ca84ae5260e7d721aef0f24973ec7611968
X-GitHub-Login: gmfawcett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Candle attempts to write user-specific settings into the application
directory (`${candle}/bin`), which is obviously a non-starter for Nix.
Worse, the inability to write settings causes a bad initial UI state,
where the path-visualization area is completely black (because all the
customizable colors, including the background, are incorrectly set to
black). The colors must be readjusted on every execution of the program.

This patch sends the settings to `~/.config/candle/settings.ini`
instead, and thereby solves the all-black display issue. (In the
unlikely case that `$HOME` is not set, `HOME=/tmp` is used as a
fallback.)
---
 pkgs/applications/misc/candle/candle-settings.diff | 7 +++++++
 pkgs/applications/misc/candle/default.nix          | 8 +++++---
 2 files changed, 12 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/applications/misc/candle/candle-settings.diff

diff --git a/pkgs/applications/misc/candle/candle-settings.diff b/pkgs/applications/misc/candle/candle-settings.diff
new file mode 100644
index 000000000000..bf74ee187df2
--- /dev/null
+++ b/pkgs/applications/misc/candle/candle-settings.diff
@@ -0,0 +1,7 @@
+--- a/frmmain.cpp	1969-12-31 19:00:01.000000000 -0500
++++ b/frmmain.cpp	2021-08-16 22:17:17.502429125 -0400
+@@ -88,1 +88,3 @@
+-    m_settingsFileName = qApp->applicationDirPath() + "/settings.ini";
++    m_settingsFileName = (getenv("HOME") ? getenv("HOME") : "/tmp");
++    m_settingsFileName.append("/.config/candle/settings.ini");
++    qDebug() << "settings file:" << m_settingsFileName;
diff --git a/pkgs/applications/misc/candle/default.nix b/pkgs/applications/misc/candle/default.nix
index 8df75b0cbd19..ad33e03c94eb 100644
--- a/pkgs/applications/misc/candle/default.nix
+++ b/pkgs/applications/misc/candle/default.nix
@@ -5,12 +5,14 @@ mkDerivation rec {
   version = "1.1";
 
   src = fetchFromGitHub {
-    owner  = "Denvi";
-    repo   = "Candle";
-    rev    = "v${version}";
+    owner = "Denvi";
+    repo = "Candle";
+    rev = "v${version}";
     sha256 = "1gpx08gdz8awbsj6lsczwgffp19z3q0r2fvm72a73qd9az29pmm0";
   };
 
+  patches = [ ./candle-settings.diff ];
+
   nativeBuildInputs = [ qmake ];
 
   sourceRoot = "source/src";
