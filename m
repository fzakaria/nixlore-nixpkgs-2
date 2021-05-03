From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud-client: segfault on initial startup
Date: Mon, 03 May 2021 13:39:38 +0000
Message-ID: <121594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121594
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 7a89726eb0dc86bd361e221c575eb9eca28ffe89 (#120051), nextcloud segfaults for me on startup, even after removing `~/.config/Nextcloud` and `~/.cache/Nextcloud`.

**Additional context**

Running with gdb:
```
Thread 13 "QQmlThread" received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0x7fffb5ffb640 (LWP 143819)]
0x00007fffef4bd590 in QQmlType::QQmlType(QQmlType const&) ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
(gdb) where
#0  0x00007fffef4bd590 in QQmlType::QQmlType(QQmlType const&) ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#1  0x00007fffef51fded in ?? ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#2  0x00007fffef521f74 in ?? ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#3  0x00007fffef522319 in ?? ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#4  0x00007fffef522319 in ?? ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#5  0x00007fffef522319 in ?? ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#6  0x00007fffef522e25 in ?? ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#7  0x00007fffef51e69f in ?? ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#8  0x00007fffef475ef5 in ?? ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#9  0x00007fffef47c5de in ?? ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#10 0x00007fffef46b535 in QQmlDataBlob::tryDone() ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#11 0x00007fffef4c55d5 in QQmlTypeLoader::setData(QQmlDataBlob*, QQmlDataBlob::SourceCodeData const&) () from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#12 0x00007fffef4c5c82 in QQmlTypeLoader::setData(QQmlDataBlob*, QString const&) ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#13 0x00007fffef4c6efc in QQmlTypeLoader::loadThread(QQmlDataBlob*) ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
--Type <RET> for more, q to quit, c to continue without paging--
#14 0x00007fffef4c72bc in QQmlTypeLoader::load(QQmlDataBlob*, QQmlTypeLoader::Mode) ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#15 0x00007fffef4c7a90 in QQmlTypeLoader::getType(QUrl const&, QQmlTypeLoader::Mode) ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#16 0x00007fffef47b4b6 in ?? ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#17 0x00007fffef47e13d in ?? ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#18 0x00007fffef4c585a in QQmlTypeLoader::setData(QQmlDataBlob*, QQmlDataBlob::SourceCodeData const&) () from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#19 0x00007fffef4c5c82 in QQmlTypeLoader::setData(QQmlDataBlob*, QString const&) ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#20 0x00007fffef4c6efc in QQmlTypeLoader::loadThread(QQmlDataBlob*) ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#21 0x00007fffef485c4d in ?? ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#22 0x00007fffef5387df in ?? ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#23 0x00007fffef538fb2 in ?? ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#24 0x00007fffee2f716f in QApplicationPrivate::notify_helper(QObject*, QEvent*) ()
   from /nix/store/1nhbxy1xi17ny1q5d3as45vzzlx1h7y4-qtbase-5.15.2/lib/libQt5Widgets.so.5
#25 0x00007fffed39b86a in QCoreApplication::notifyInternal2(QObject*, QEvent*) ()
   from /nix/store/1nhbxy1xi17ny1q5d3as45vzzlx1h7y4-qtbase-5.15.2/lib/libQt5Core.so.5
#26 0x00007fffed39e371 in QCoreApplicationPrivate::sendPostedEvents(QObject*, int, QThreadData*)
    () from /nix/store/1nhbxy1xi17ny1q5d3as45vzzlx1h7y4-qtbase-5.15.2/lib/libQt5Core.so.5
#27 0x00007fffed3f3c33 in ?? ()
   from /nix/store/1nhbxy1xi17ny1q5d3as45vzzlx1h7y4-qtbase-5.15.2/lib/libQt5Core.so.5
#28 0x00007fffed785bcb in g_main_context_dispatch ()
   from /nix/store/b2rb9zf2qmwkzb29dyjg0qan421hnpnl-glib-2.66.8/lib/libglib-2.0.so.0
#29 0x00007fffed785e78 in g_main_context_iterate.constprop ()
   from /nix/store/b2rb9zf2qmwkzb29dyjg0qan421hnpnl-glib-2.66.8/lib/libglib-2.0.so.0
#30 0x00007fffed785f2f in g_main_context_iteration ()
   from /nix/store/b2rb9zf2qmwkzb29dyjg0qan421hnpnl-glib-2.66.8/lib/libglib-2.0.so.0
#31 0x00007fffed3f329f in QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) () from /nix/store/1nhbxy1xi17ny1q5d3as45vzzlx1h7y4-qtbase-5.15.2/lib/libQt5Core.so.5
#32 0x00007fffed39a1bb in QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>) ()
   from /nix/store/1nhbxy1xi17ny1q5d3as45vzzlx1h7y4-qtbase-5.15.2/lib/libQt5Core.so.5
#33 0x00007fffed1a985b in QThread::exec() ()
   from /nix/store/1nhbxy1xi17ny1q5d3as45vzzlx1h7y4-qtbase-5.15.2/lib/libQt5Core.so.5
#34 0x00007fffef538495 in ?? ()
   from /nix/store/3a92lrjmyszlrj94wz3fxzndrmsnady2-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#35 0x00007fffed1aab23 in ?? ()
   from /nix/store/1nhbxy1xi17ny1q5d3as45vzzlx1h7y4-qtbase-5.15.2/lib/libQt5Core.so.5
#36 0x00007fffecbc7e9e in start_thread ()
   from /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/libpthread.so.0
#37 0x00007fffeccdd49f in clone ()
   from /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/libc.so.6
(gdb)
```
**Notify maintainers**

@Kranzes @caugner

**Metadata**

On nixos-unstable at 4518794ee53d109d551c210a6d195b79e9995a90

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.30, NixOS, 21.05.git.93de027ee04 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.03pre194293.2436c27541b"`
 - nixpkgs: `/home/aengelen/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121594
