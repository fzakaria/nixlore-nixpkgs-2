From: "Graham Fawcett" <fawcett@uwindsor.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] candle: Use Qt's StandardPaths to compute config-storage location
Date: Wed, 18 Aug 2021 05:11:18 +0000
Message-ID: <134605.patch.36bb7a0f54bc@nixpkgs.nixlore.dev>
In-Reply-To: <134605@nixpkgs.nixlore.dev>
References: <134605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134605/commits/36bb7a0f54bc5cda8bdd7a5fa5e80faab66cdbd4
X-GitHub-Login: gmfawcett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/candle/candle-settings.diff             | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/candle/candle-settings.diff b/pkgs/applications/misc/candle/candle-settings.diff
index acb278f24df1..7c4266d6f09f 100644
--- a/pkgs/applications/misc/candle/candle-settings.diff
+++ b/pkgs/applications/misc/candle/candle-settings.diff
@@ -1,8 +1,14 @@
 --- a/frmmain.cpp	1969-12-31 19:00:01.000000000 -0500
-+++ b/frmmain.cpp	2021-08-16 22:17:17.502429125 -0400
-@@ -88,1 +88,4 @@
++++ b/frmmain.cpp	2021-08-23 15:03:31.120290676 -0400
+@@ -34,0 +35 @@
++#include <QStandardPaths>
+@@ -87,2 +88,7 @@
+-    // Loading settings
 -    m_settingsFileName = qApp->applicationDirPath() + "/settings.ini";
-+    // follow XDG standards
-+    m_settingsFileName = getenv("XDG_CONFIG_HOME") ? getenv("XDG_CONFIG_HOME") : getenv("HOME") ? getenv("HOME") + QString("/.config") : "/tmp";
-+    m_settingsFileName.append("/candle/settings.ini");
++    // Loading settings: Use Qt standard paths for locating the settings file.
++    // (Upstream version tries to store it in the application binary directory.)
++    m_settingsFileName = QStandardPaths::locate(QStandardPaths::ConfigLocation, "candle/settings.ini");
++    if (m_settingsFileName.isEmpty()) {
++      m_settingsFileName = QStandardPaths::writableLocation(QStandardPaths::ConfigLocation) + "/candle/settings.ini";
++    }
 +    qDebug() << "Settings file:" << m_settingsFileName;
