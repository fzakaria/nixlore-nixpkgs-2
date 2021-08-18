From: "Graham Fawcett" <fawcett@uwindsor.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] candle: follow XDG standards for config directory; change maintainer
Date: Wed, 18 Aug 2021 05:11:17 +0000
Message-ID: <134605.patch.ba16639fa7e4@nixpkgs.nixlore.dev>
In-Reply-To: <134605@nixpkgs.nixlore.dev>
References: <134605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134605/commits/ba16639fa7e42913350d306b1999c9707096cfb6
X-GitHub-Login: gmfawcett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matti-kariluoma wishes to give up maintenance of candle; see
https://github.com/NixOS/nixpkgs/pull/134605#issuecomment-901462507 .
I'm willing to take responsibility for it.
---
 maintainers/maintainer-list.nix                    | 6 ++++++
 pkgs/applications/misc/candle/candle-settings.diff | 9 +++++----
 pkgs/applications/misc/candle/default.nix          | 5 +++--
 3 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8e18d02698e9..57dc9c3366f7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3831,6 +3831,12 @@
     githubId = 1447245;
     name = "Robin Gloster";
   };
+  gmfawcett = {
+    email = "graham.fawcett@gmail.com";
+    github = "gmfawcett";
+    githubId = 49970;
+    name = "Graham Fawcett";
+  };
   gnxlxnxx = {
     email = "gnxlxnxx@web.de";
     github = "gnxlxnxx";
diff --git a/pkgs/applications/misc/candle/candle-settings.diff b/pkgs/applications/misc/candle/candle-settings.diff
index bf74ee187df2..acb278f24df1 100644
--- a/pkgs/applications/misc/candle/candle-settings.diff
+++ b/pkgs/applications/misc/candle/candle-settings.diff
@@ -1,7 +1,8 @@
 --- a/frmmain.cpp	1969-12-31 19:00:01.000000000 -0500
 +++ b/frmmain.cpp	2021-08-16 22:17:17.502429125 -0400
-@@ -88,1 +88,3 @@
+@@ -88,1 +88,4 @@
 -    m_settingsFileName = qApp->applicationDirPath() + "/settings.ini";
-+    m_settingsFileName = (getenv("HOME") ? getenv("HOME") : "/tmp");
-+    m_settingsFileName.append("/.config/candle/settings.ini");
-+    qDebug() << "settings file:" << m_settingsFileName;
++    // follow XDG standards
++    m_settingsFileName = getenv("XDG_CONFIG_HOME") ? getenv("XDG_CONFIG_HOME") : getenv("HOME") ? getenv("HOME") + QString("/.config") : "/tmp";
++    m_settingsFileName.append("/candle/settings.ini");
++    qDebug() << "Settings file:" << m_settingsFileName;
diff --git a/pkgs/applications/misc/candle/default.nix b/pkgs/applications/misc/candle/default.nix
index ad33e03c94eb..e07d21b3edf9 100644
--- a/pkgs/applications/misc/candle/default.nix
+++ b/pkgs/applications/misc/candle/default.nix
@@ -26,9 +26,10 @@ mkDerivation rec {
   buildInputs = [ qtbase qtserialport ];
 
   meta = with lib; {
-    description = "GRBL controller application with G-Code visualizer written in Qt";
+    description =
+      "GRBL controller application with G-Code visualizer written in Qt";
     homepage = "https://github.com/Denvi/Candle";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ matti-kariluoma ];
+    maintainers = with maintainers; [ gmfawcett ];
   };
 }
