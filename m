From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-desktop crashes on startup
Date: Mon, 21 Jun 2021 12:55:42 +0000
Message-ID: <127324.c865009564@nixpkgs.nixlore.dev>
In-Reply-To: <127324@nixpkgs.nixlore.dev>
References: <127324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127324#issuecomment-865009564
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happens for me as well, including a stacktrace from gdb.
```
#0  0x00007fffef7561d0 in QQmlType::QQmlType(QQmlType const&) () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#1  0x00007fffef7bc6df in ?? () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#2  0x00007fffef7bf2b4 in ?? () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#3  0x00007fffef7bf644 in ?? () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#4  0x00007fffef7bf644 in ?? () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#5  0x00007fffef7c0162 in ?? () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#6  0x00007fffef7bae90 in ?? () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#7  0x00007fffef70c1c5 in ?? () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#8  0x00007fffef7122e2 in ?? () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#9  0x00007fffef6ffd65 in QQmlDataBlob::tryDone() () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#10 0x00007fffef75ee75 in QQmlTypeLoader::setData(QQmlDataBlob*, QQmlDataBlob::SourceCodeData const&) () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#11 0x00007fffef75f5c2 in QQmlTypeLoader::setData(QQmlDataBlob*, QString const&) () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#12 0x00007fffef760970 in QQmlTypeLoader::loadThread(QQmlDataBlob*) () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#13 0x00007fffef760d9c in QQmlTypeLoader::load(QQmlDataBlob*, QQmlTypeLoader::Mode) () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#14 0x00007fffef761640 in QQmlTypeLoader::getType(QUrl const&, QQmlTypeLoader::Mode) () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#15 0x00007fffef711366 in ?? () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#16 0x00007fffef713f6d in ?? () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#17 0x00007fffef75f12a in QQmlTypeLoader::setData(QQmlDataBlob*, QQmlDataBlob::SourceCodeData const&) () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#18 0x00007fffef75f5c2 in QQmlTypeLoader::setData(QQmlDataBlob*, QString const&) () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#19 0x00007fffef760970 in QQmlTypeLoader::loadThread(QQmlDataBlob*) () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#20 0x00007fffef71bafd in ?? () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#21 0x00007fffef7d87df in ?? () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#22 0x00007fffef7d8fb2 in ?? () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#23 0x00007fffee52474f in QApplicationPrivate::notify_helper(QObject*, QEvent*) () from /nix/store/lxjazf4faixxfcyr4r045pfx2sxgaf6x-qtbase-5.15.2/lib/libQt5Widgets.so.5
#24 0x00007fffed5a93ca in QCoreApplication::notifyInternal2(QObject*, QEvent*) () from /nix/store/lxjazf4faixxfcyr4r045pfx2sxgaf6x-qtbase-5.15.2/lib/libQt5Core.so.5
#25 0x00007fffed5ac411 in QCoreApplicationPrivate::sendPostedEvents(QObject*, int, QThreadData*) () from /nix/store/lxjazf4faixxfcyr4r045pfx2sxgaf6x-qtbase-5.15.2/lib/libQt5Core.so.5
#26 0x00007fffed601ec3 in ?? () from /nix/store/lxjazf4faixxfcyr4r045pfx2sxgaf6x-qtbase-5.15.2/lib/libQt5Core.so.5
#27 0x00007fffed99f5ab in g_main_context_dispatch () from /nix/store/z3lf066csyma75624syd2vcklry8vqhd-glib-2.68.2/lib/libglib-2.0.so.0
#28 0x00007fffed99f858 in g_main_context_iterate.constprop () from /nix/store/z3lf066csyma75624syd2vcklry8vqhd-glib-2.68.2/lib/libglib-2.0.so.0
#29 0x00007fffed99f90f in g_main_context_iteration () from /nix/store/z3lf066csyma75624syd2vcklry8vqhd-glib-2.68.2/lib/libglib-2.0.so.0
#30 0x00007fffed601520 in QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) () from /nix/store/lxjazf4faixxfcyr4r045pfx2sxgaf6x-qtbase-5.15.2/lib/libQt5Core.so.5
#31 0x00007fffed5a7d7b in QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>) () from /nix/store/lxjazf4faixxfcyr4r045pfx2sxgaf6x-qtbase-5.15.2/lib/libQt5Core.so.5
#32 0x00007fffed3b5eeb in QThread::exec() () from /nix/store/lxjazf4faixxfcyr4r045pfx2sxgaf6x-qtbase-5.15.2/lib/libQt5Core.so.5
#33 0x00007fffef7d8475 in ?? () from /nix/store/xbcazjfz6fdq1i780d8bnciwzmhndwyb-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#34 0x00007fffed3b71b3 in ?? () from /nix/store/lxjazf4faixxfcyr4r045pfx2sxgaf6x-qtbase-5.15.2/lib/libQt5Core.so.5
#35 0x00007fffecdd3e9e in start_thread () from /nix/store/ikl21vjfq900ccbqg1xasp83kadw6q8y-glibc-2.32-46/lib/libpthread.so.0
#36 0x00007fffecee949f in clone () from /nix/store/ikl21vjfq900ccbqg1xasp83kadw6q8y-glibc-2.32-46/lib/libc.so.6
```
