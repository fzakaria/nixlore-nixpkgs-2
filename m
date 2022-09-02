From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/25] qtcreator: 5.0.3 -> 9.0.1
Date: Fri, 02 Sep 2022 20:01:15 +0000
Message-ID: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Description of changes

fix #173751
fix #197006

#### TODO

* fix segfault
  * enable debug build with `cmakeBuildType = "Debug";`
  * run `QT_LOGGING_RULES='*.debug=true' qtcreator` to see `qDebug` messages
  * fix `spec->d->kill();`
  * fix loading of `QmlProjectPlugin`
  * fix loading of plugins
  * upstream issue https://bugreports.qt.io/browse/QTCREATORBUG-28132
* test `clang`
  * do we need [qt-clang](https://code.qt.io/cgit/clang/llvm-project.git/)?
  * do we need [clazy](https://code.qt.io/cgit/clang/clazy.git/)?
    * https://github.com/KDE/clazy Qt-oriented static code analyzer based on the Clang framework
* use clang 14
* add qtwebengine. why does it rebuild qtwebengine on my machine?
* do we need [litehtml](https://github.com/litehtml/litehtml)? to generate docs?

https://code.qt.io/cgit/qt-creator/qt-creator.git/tree/README.md

#### segfault
```
#0  0x00007fffdb4eb56c in QmlProjectManager::Internal::QmlProjectPlugin::~QmlProjectPlugin() ()
   from /nix/store/kgg4lvi7hfy2zaph1r940jvpl4pd83v4-qtcreator-8.0.1/lib/qtcreator/plugins/libQmlProjectManager.so
#1  0x00007fffdb4eb689 in QmlProjectManager::Internal::QmlProjectPlugin::~QmlProjectPlugin() ()
   from /nix/store/kgg4lvi7hfy2zaph1r940jvpl4pd83v4-qtcreator-8.0.1/lib/qtcreator/plugins/libQmlProjectManager.so
#2  0x00007ffff7f9b016 in ExtensionSystem::Internal::PluginSpecPrivate::kill() ()
   from /nix/store/kgg4lvi7hfy2zaph1r940jvpl4pd83v4-qtcreator-8.0.1/bin/../lib/qtcreator/libExtensionSystem.so.8
#3  0x00007ffff7f90237 in ExtensionSystem::Internal::PluginManagerPrivate::loadPlugins() ()
   from /nix/store/kgg4lvi7hfy2zaph1r940jvpl4pd83v4-qtcreator-8.0.1/bin/../lib/qtcreator/libExtensionSystem.so.8
#4  0x000000000040ca28 in main ()
```
seems not related to #177720
because dropping the cache has no effect:
`find ${XDG_CACHE_HOME:-$HOME/.cache}/**/qmlcache -type f -delete`

looks like a double-free in `~QmlProjectPlugin()`
```cc
// qt-creator-opensource-src-8.0.1/src/libs/extensionsystem/pluginmanager.cpp

void PluginManagerPrivate::loadPlugins()
{
    const QVector<PluginSpec *> queue = loadQueue();
    Utils::setMimeStartupPhase(MimeStartupPhase::PluginsLoading);
    for (PluginSpec *spec : queue)
        loadPlugin(spec, PluginSpec::Loaded);

    Utils::setMimeStartupPhase(MimeStartupPhase::PluginsInitializing);
    for (PluginSpec *spec : queue)
        loadPlugin(spec, PluginSpec::Initialized);

    Utils::setMimeStartupPhase(MimeStartupPhase::PluginsDelayedInitializing);
    Utils::reverseForeach(queue, [this](PluginSpec *spec) {
        loadPlugin(spec, PluginSpec::Running);
        if (spec->state() == PluginSpec::Running) {
            delayedInitializeQueue.push(spec);
        } else {
            // Plugin initialization failed, so cleanup after it
            spec->d->kill();
        }
    });
    emit q->pluginsChanged();
    // ...
}
```
#### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/189504
base-commit: 6fd0c4dbe480683ca2256f66ba330ae2261d08a2
