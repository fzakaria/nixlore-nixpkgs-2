From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/25] debug: pluginmanager.cpp debug prints
Date: Fri, 02 Sep 2022 20:01:24 +0000
Message-ID: <189504.patch.cfb1a1282577@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504/commits/cfb1a1282577771004461a0861895a76fe3a8537
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/libs/extensionsystem/pluginmanager.cpp               | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/qtcreator/src/qt-creator-opensource-src-8.0.1/src/libs/extensionsystem/pluginmanager.cpp b/pkgs/development/tools/qtcreator/src/qt-creator-opensource-src-8.0.1/src/libs/extensionsystem/pluginmanager.cpp
index a758534a04a5..e4116e0cd3a1 100644
--- a/pkgs/development/tools/qtcreator/src/qt-creator-opensource-src-8.0.1/src/libs/extensionsystem/pluginmanager.cpp
+++ b/pkgs/development/tools/qtcreator/src/qt-creator-opensource-src-8.0.1/src/libs/extensionsystem/pluginmanager.cpp
@@ -1369,10 +1369,15 @@ void PluginManagerPrivate::loadPlugins()
         loadPlugin(spec, PluginSpec::Initialized);
     }
 
+    qDebug() << "PluginManagerPrivate::loadPlugins PluginSpec::Loaded" << PluginSpec::Loaded;
+    qDebug() << "PluginManagerPrivate::loadPlugins PluginSpec::Initialized" << PluginSpec::Initialized;
+    qDebug() << "PluginManagerPrivate::loadPlugins PluginSpec::Running" << PluginSpec::Running;
+
     Utils::setMimeStartupPhase(MimeStartupPhase::PluginsDelayedInitializing);
     Utils::reverseForeach(queue, [this](PluginSpec *spec) {
         qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "loadPlugin Running";
         loadPlugin(spec, PluginSpec::Running);
+        qDebug() << "PluginManagerPrivate::loadPlugins spec" << spec << spec->name() << spec->version() << "state" << spec->state();
         if (spec->state() == PluginSpec::Running) {
             delayedInitializeQueue.push(spec);
         } else {
