From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/25] debug: pluginmanager.cpp: always print state
Date: Fri, 02 Sep 2022 20:01:27 +0000
Message-ID: <189504.patch.464a9868db7f@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504/commits/464a9868db7fdf53e75be50862f2c5b6160b4504
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/libs/extensionsystem/pluginmanager.cpp           | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/qtcreator/src/qt-creator-opensource-src-8.0.1/src/libs/extensionsystem/pluginmanager.cpp b/pkgs/development/tools/qtcreator/src/qt-creator-opensource-src-8.0.1/src/libs/extensionsystem/pluginmanager.cpp
index 8ac3d3b8739c..751d10454fa7 100644
--- a/pkgs/development/tools/qtcreator/src/qt-creator-opensource-src-8.0.1/src/libs/extensionsystem/pluginmanager.cpp
+++ b/pkgs/development/tools/qtcreator/src/qt-creator-opensource-src-8.0.1/src/libs/extensionsystem/pluginmanager.cpp
@@ -1359,13 +1359,13 @@ void PluginManagerPrivate::loadPlugins()
     const QVector<PluginSpec *> queue = loadQueue();
     Utils::setMimeStartupPhase(MimeStartupPhase::PluginsLoading);
     for (PluginSpec *spec : queue) {
-        qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "data" << spec->d << "loadPlugin Loaded";
+        qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "data" << spec->d << "state" << spec->state() << "loadPlugin Loaded";
         loadPlugin(spec, PluginSpec::Loaded);
     }
 
     Utils::setMimeStartupPhase(MimeStartupPhase::PluginsInitializing);
     for (PluginSpec *spec : queue) {
-        qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "data" << spec->d << "loadPlugin Initialized";
+        qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "data" << spec->d << "state" << spec->state() << "loadPlugin Initialized";
         loadPlugin(spec, PluginSpec::Initialized);
     }
 
@@ -1383,14 +1383,13 @@ void PluginManagerPrivate::loadPlugins()
 
     Utils::setMimeStartupPhase(MimeStartupPhase::PluginsDelayedInitializing);
     Utils::reverseForeach(queue, [this](PluginSpec *spec) {
-        qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "data" << spec->d << "loadPlugin Running";
+        qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "data" << spec->d << "state" << spec->state() << "loadPlugin Running";
         loadPlugin(spec, PluginSpec::Running);
-        qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "data" << spec->d << "state" << spec->state();
         if (spec->state() == PluginSpec::Running) {
             delayedInitializeQueue.push(spec);
         } else {
             // Plugin initialization failed, so cleanup after it
-            qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "data" << spec->d << "spec->d->kill()";
+            qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "data" << spec->d << "state" << spec->state() << "spec->d->kill()";
             spec->d->kill();
         }
     });
