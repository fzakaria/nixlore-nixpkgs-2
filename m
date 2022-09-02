From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/25] debug: pluginmanager.cpp pretty debug prints
Date: Fri, 02 Sep 2022 20:01:23 +0000
Message-ID: <189504.patch.fb390989ff08@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504/commits/fb390989ff086d39d3ba9901c06c97b10fe339d3
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/libs/extensionsystem/pluginmanager.cpp            | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/qtcreator/src/qt-creator-opensource-src-8.0.1/src/libs/extensionsystem/pluginmanager.cpp b/pkgs/development/tools/qtcreator/src/qt-creator-opensource-src-8.0.1/src/libs/extensionsystem/pluginmanager.cpp
index d1a1611b4286..a758534a04a5 100644
--- a/pkgs/development/tools/qtcreator/src/qt-creator-opensource-src-8.0.1/src/libs/extensionsystem/pluginmanager.cpp
+++ b/pkgs/development/tools/qtcreator/src/qt-creator-opensource-src-8.0.1/src/libs/extensionsystem/pluginmanager.cpp
@@ -1359,25 +1359,25 @@ void PluginManagerPrivate::loadPlugins()
     const QVector<PluginSpec *> queue = loadQueue();
     Utils::setMimeStartupPhase(MimeStartupPhase::PluginsLoading);
     for (PluginSpec *spec : queue) {
-        qDebug() << "PluginManagerPrivate::loadPlugins loadPlugin Loaded" << spec << spec->name() << spec->version();
+        qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "loadPlugin Loaded";
         loadPlugin(spec, PluginSpec::Loaded);
     }
 
     Utils::setMimeStartupPhase(MimeStartupPhase::PluginsInitializing);
     for (PluginSpec *spec : queue) {
-        qDebug() << "PluginManagerPrivate::loadPlugins loadPlugin Initialized" << spec << spec->name() << spec->version();
+        qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "loadPlugin Initialized";
         loadPlugin(spec, PluginSpec::Initialized);
     }
 
     Utils::setMimeStartupPhase(MimeStartupPhase::PluginsDelayedInitializing);
     Utils::reverseForeach(queue, [this](PluginSpec *spec) {
-        qDebug() << "PluginManagerPrivate::loadPlugins loadPlugin Running" << spec << spec->name() << spec->version();
+        qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "loadPlugin Running";
         loadPlugin(spec, PluginSpec::Running);
         if (spec->state() == PluginSpec::Running) {
             delayedInitializeQueue.push(spec);
         } else {
             // Plugin initialization failed, so cleanup after it
-            qDebug() << "PluginManagerPrivate::loadPlugins spec->d->kill()" << spec << spec->name() << spec->version();
+            qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "spec->d->kill()";
             spec->d->kill();
         }
     });
