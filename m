From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/25] pluginmanager.cpp: debug print: data pointer
Date: Fri, 02 Sep 2022 20:01:26 +0000
Message-ID: <189504.patch.f75c56efa473@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504/commits/f75c56efa473de94aba2233484ebe165db548eaa
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/libs/extensionsystem/pluginmanager.cpp | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/qtcreator/src/qt-creator-opensource-src-8.0.1/src/libs/extensionsystem/pluginmanager.cpp b/pkgs/development/tools/qtcreator/src/qt-creator-opensource-src-8.0.1/src/libs/extensionsystem/pluginmanager.cpp
index e4116e0cd3a1..8ac3d3b8739c 100644
--- a/pkgs/development/tools/qtcreator/src/qt-creator-opensource-src-8.0.1/src/libs/extensionsystem/pluginmanager.cpp
+++ b/pkgs/development/tools/qtcreator/src/qt-creator-opensource-src-8.0.1/src/libs/extensionsystem/pluginmanager.cpp
@@ -1359,30 +1359,38 @@ void PluginManagerPrivate::loadPlugins()
     const QVector<PluginSpec *> queue = loadQueue();
     Utils::setMimeStartupPhase(MimeStartupPhase::PluginsLoading);
     for (PluginSpec *spec : queue) {
-        qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "loadPlugin Loaded";
+        qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "data" << spec->d << "loadPlugin Loaded";
         loadPlugin(spec, PluginSpec::Loaded);
     }
 
     Utils::setMimeStartupPhase(MimeStartupPhase::PluginsInitializing);
     for (PluginSpec *spec : queue) {
-        qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "loadPlugin Initialized";
+        qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "data" << spec->d << "loadPlugin Initialized";
         loadPlugin(spec, PluginSpec::Initialized);
     }
 
+    // qt-creator-opensource-src-8.0.1/src/libs/extensionsystem/pluginspec.h
+    // class PluginSpec {
+    //   enum State { Invalid, Read, Resolved, Loaded, Initialized, Running, Stopped, Deleted };
+    qDebug() << "PluginManagerPrivate::loadPlugins PluginSpec::Invalid" << PluginSpec::Invalid;
+    qDebug() << "PluginManagerPrivate::loadPlugins PluginSpec::Read" << PluginSpec::Read;
+    qDebug() << "PluginManagerPrivate::loadPlugins PluginSpec::Resolved" << PluginSpec::Resolved;
     qDebug() << "PluginManagerPrivate::loadPlugins PluginSpec::Loaded" << PluginSpec::Loaded;
     qDebug() << "PluginManagerPrivate::loadPlugins PluginSpec::Initialized" << PluginSpec::Initialized;
     qDebug() << "PluginManagerPrivate::loadPlugins PluginSpec::Running" << PluginSpec::Running;
+    qDebug() << "PluginManagerPrivate::loadPlugins PluginSpec::Stopped" << PluginSpec::Stopped;
+    qDebug() << "PluginManagerPrivate::loadPlugins PluginSpec::Deleted" << PluginSpec::Deleted;
 
     Utils::setMimeStartupPhase(MimeStartupPhase::PluginsDelayedInitializing);
     Utils::reverseForeach(queue, [this](PluginSpec *spec) {
-        qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "loadPlugin Running";
+        qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "data" << spec->d << "loadPlugin Running";
         loadPlugin(spec, PluginSpec::Running);
-        qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "state" << spec->state();
+        qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "data" << spec->d << "state" << spec->state();
         if (spec->state() == PluginSpec::Running) {
             delayedInitializeQueue.push(spec);
         } else {
             // Plugin initialization failed, so cleanup after it
-            qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "spec->d->kill()";
+            qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "data" << spec->d << "spec->d->kill()";
             spec->d->kill();
         }
     });
