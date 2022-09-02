From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/25] debug: welcomeplugin.cpp: print to std::cout
Date: Fri, 02 Sep 2022 20:01:28 +0000
Message-ID: <189504.patch.f24b05fbd943@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504/commits/f24b05fbd94385174815f9484abf234877a0093e
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/plugins/welcome/welcomeplugin.cpp                  | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/tools/qtcreator/src/qt-creator-opensource-src-8.0.1/src/plugins/welcome/welcomeplugin.cpp b/pkgs/development/tools/qtcreator/src/qt-creator-opensource-src-8.0.1/src/plugins/welcome/welcomeplugin.cpp
index 0bba0af9b47d..8eedf1b75956 100644
--- a/pkgs/development/tools/qtcreator/src/qt-creator-opensource-src-8.0.1/src/plugins/welcome/welcomeplugin.cpp
+++ b/pkgs/development/tools/qtcreator/src/qt-creator-opensource-src-8.0.1/src/plugins/welcome/welcomeplugin.cpp
@@ -62,6 +62,7 @@
 #include <QTimer>
 #include <QVBoxLayout>
 #include <QDebug>
+#include <iostream>
 
 using namespace Core;
 using namespace Core::WelcomePageHelpers;
@@ -145,6 +146,7 @@ public:
 
     bool initialize(const QStringList &arguments, QString *) final
     {
+        std::cout << "WelcomePlugin::initialize" << this;
         qDebug() << "WelcomePlugin::initialize" << this;
 
         m_welcomeMode = new WelcomeMode;
@@ -171,7 +173,9 @@ public:
 
     void extensionsInitialized() final
     {
+        std::cout << "WelcomePlugin::extensionsInitialized" << this;
         qDebug() << "WelcomePlugin::extensionsInitialized" << this;
+
         m_welcomeMode->initPlugins();
         ModeManager::activateMode(m_welcomeMode->id());
     }
@@ -364,6 +368,7 @@ public:
 
 WelcomeMode::WelcomeMode()
 {
+    std::cout << "WelcomeMode::WelcomeMode" << this;
     qDebug() << "WelcomeMode::WelcomeMode" << this;
 
     setDisplayName(tr("Welcome"));
@@ -432,7 +437,9 @@ WelcomeMode::~WelcomeMode()
 
 void WelcomeMode::initPlugins()
 {
+    std::cout << "WelcomeMode::initPlugins" << this;
     qDebug() << "WelcomeMode::initPlugins" << this;
+
     QSettings *settings = ICore::settings();
     m_activePage = Id::fromSetting(settings->value(currentPageSettingsKeyC));
 
