From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tokodon: init at 22.11.2
Date: Mon, 31 Oct 2022 12:37:52 +0000
Message-ID: <170466.c1297024510@nixpkgs.nixlore.dev>
In-Reply-To: <170466@nixpkgs.nixlore.dev>
References: <170466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170466#issuecomment-1297024510
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regarding the segfault:
```
(gdb) thread 5
(gdb) bt
#0  0x00007ffff74bcaa0 in QQmlType::QQmlType(QQmlType const&) () from /nix/store/npf34d0v9za7snrrnsppp2mxvspd2jji-qtdeclarative-5.15.6/lib/libQt5Qml.so.5
#1  0x00007ffff75239bc in ?? () from /nix/store/npf34d0v9za7snrrnsppp2mxvspd2jji-qtdeclarative-5.15.6/lib/libQt5Qml.so.5
#2  0x00007ffff75265b1 in ?? () from /nix/store/npf34d0v9za7snrrnsppp2mxvspd2jji-qtdeclarative-5.15.6/lib/libQt5Qml.so.5
#3  0x00007ffff752694c in ?? () from /nix/store/npf34d0v9za7snrrnsppp2mxvspd2jji-qtdeclarative-5.15.6/lib/libQt5Qml.so.5
#4  0x00007ffff7527174 in ?? () from /nix/store/npf34d0v9za7snrrnsppp2mxvspd2jji-qtdeclarative-5.15.6/lib/libQt5Qml.so.5
#5  0x00007ffff752206b in ?? () from /nix/store/npf34d0v9za7snrrnsppp2mxvspd2jji-qtdeclarative-5.15.6/lib/libQt5Qml.so.5
#6  0x00007ffff7471995 in ?? () from /nix/store/npf34d0v9za7snrrnsppp2mxvspd2jji-qtdeclarative-5.15.6/lib/libQt5Qml.so.5
#7  0x00007ffff74778d7 in ?? () from /nix/store/npf34d0v9za7snrrnsppp2mxvspd2jji-qtdeclarative-5.15.6/lib/libQt5Qml.so.5
#8  0x00007ffff7465415 in QQmlDataBlob::tryDone() () from /nix/store/npf34d0v9za7snrrnsppp2mxvspd2jji-qtdeclarative-5.15.6/lib/libQt5Qml.so.5
#9  0x00007ffff74c56e5 in QQmlTypeLoader::setData(QQmlDataBlob*, QQmlDataBlob::SourceCodeData const&) ()
   from /nix/store/npf34d0v9za7snrrnsppp2mxvspd2jji-qtdeclarative-5.15.6/lib/libQt5Qml.so.5
#10 0x00007ffff74c5e32 in QQmlTypeLoader::setData(QQmlDataBlob*, QString const&) () from /nix/store/npf34d0v9za7snrrnsppp2mxvspd2jji-qtdeclarative-5.15.6/lib/libQt5Qml.so.5
#11 0x00007ffff74c7200 in QQmlTypeLoader::loadThread(QQmlDataBlob*) () from /nix/store/npf34d0v9za7snrrnsppp2mxvspd2jji-qtdeclarative-5.15.6/lib/libQt5Qml.so.5
#12 0x00007ffff7480fad in ?? () from /nix/store/npf34d0v9za7snrrnsppp2mxvspd2jji-qtdeclarative-5.15.6/lib/libQt5Qml.so.5
#13 0x00007ffff75407cf in ?? () from /nix/store/npf34d0v9za7snrrnsppp2mxvspd2jji-qtdeclarative-5.15.6/lib/libQt5Qml.so.5
#14 0x00007ffff7540f92 in ?? () from /nix/store/npf34d0v9za7snrrnsppp2mxvspd2jji-qtdeclarative-5.15.6/lib/libQt5Qml.so.5
#15 0x00007ffff691976f in QApplicationPrivate::notify_helper(QObject*, QEvent*) () from /nix/store/hnii4vframpg90xzq0x4l8s7sn4sdm09-qtbase-5.15.6/lib/libQt5Widgets.so.5
#16 0x00007ffff5dc04fa in QCoreApplication::notifyInternal2(QObject*, QEvent*) () from /nix/store/hnii4vframpg90xzq0x4l8s7sn4sdm09-qtbase-5.15.6/lib/libQt5Core.so.5
#17 0x00007ffff5dc3617 in QCoreApplicationPrivate::sendPostedEvents(QObject*, int, QThreadData*) () from /nix/store/hnii4vframpg90xzq0x4l8s7sn4sdm09-qtbase-5.15.6/lib/libQt5Core.so.5
#18 0x00007ffff5e18cf3 in ?? () from /nix/store/hnii4vframpg90xzq0x4l8s7sn4sdm09-qtbase-5.15.6/lib/libQt5Core.so.5
#19 0x00007ffff517496b in g_main_context_dispatch () from /nix/store/52c73s4b53szj1wf9ai43ignvgnq8scz-glib-2.74.0/lib/libglib-2.0.so.0
#20 0x00007ffff5174c18 in g_main_context_iterate.constprop () from /nix/store/52c73s4b53szj1wf9ai43ignvgnq8scz-glib-2.74.0/lib/libglib-2.0.so.0
#21 0x00007ffff5174ccf in g_main_context_iteration () from /nix/store/52c73s4b53szj1wf9ai43ignvgnq8scz-glib-2.74.0/lib/libglib-2.0.so.0
#22 0x00007ffff5e18354 in QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) () from /nix/store/hnii4vframpg90xzq0x4l8s7sn4sdm09-qtbase-5.15.6/lib/libQt5Core.so.5
#23 0x00007ffff5dbee7b in QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>) () from /nix/store/hnii4vframpg90xzq0x4l8s7sn4sdm09-qtbase-5.15.6/lib/libQt5Core.so.5
#24 0x00007ffff5bcaacb in QThread::exec() () from /nix/store/hnii4vframpg90xzq0x4l8s7sn4sdm09-qtbase-5.15.6/lib/libQt5Core.so.5
#25 0x00007ffff7540465 in ?? () from /nix/store/npf34d0v9za7snrrnsppp2mxvspd2jji-qtdeclarative-5.15.6/lib/libQt5Qml.so.5
#26 0x00007ffff5bcbde1 in ?? () from /nix/store/hnii4vframpg90xzq0x4l8s7sn4sdm09-qtbase-5.15.6/lib/libQt5Core.so.5
#27 0x00007ffff5663e86 in start_thread () from /nix/store/g8d5bnh9mh1364x17mjyc731fsi9a61m-glibc-2.35-163/lib/libc.so.6
#28 0x00007ffff56eac60 in clone3 () from /nix/store/g8d5bnh9mh1364x17mjyc731fsi9a61m-glibc-2.35-163/lib/libc.so.6

(gdb) thread 1
(gdb) bt
#0  0x00007ffff56607d5 in __futex_abstimed_wait_common () from /nix/store/g8d5bnh9mh1364x17mjyc731fsi9a61m-glibc-2.35-163/lib/libc.so.6
#1  0x00007ffff5663202 in pthread_cond_wait@@GLIBC_2.3.2 () from /nix/store/g8d5bnh9mh1364x17mjyc731fsi9a61m-glibc-2.35-163/lib/libc.so.6
#2  0x00007ffff5bd1e2b in QWaitCondition::wait(QMutex*, QDeadlineTimer) () from /nix/store/hnii4vframpg90xzq0x4l8s7sn4sdm09-qtbase-5.15.6/lib/libQt5Core.so.5
#3  0x00007ffff7540bac in ?? () from /nix/store/npf34d0v9za7snrrnsppp2mxvspd2jji-qtdeclarative-5.15.6/lib/libQt5Qml.so.5
#4  0x00007ffff74c75c1 in QQmlTypeLoader::load(QQmlDataBlob*, QQmlTypeLoader::Mode) () from /nix/store/npf34d0v9za7snrrnsppp2mxvspd2jji-qtdeclarative-5.15.6/lib/libQt5Qml.so.5
#5  0x00007ffff74c7f00 in QQmlTypeLoader::getType(QUrl const&, QQmlTypeLoader::Mode) () from /nix/store/npf34d0v9za7snrrnsppp2mxvspd2jji-qtdeclarative-5.15.6/lib/libQt5Qml.so.5
#6  0x00007ffff74a057d in QQmlComponentPrivate::loadUrl(QUrl const&, QQmlComponent::CompilationMode) ()
   from /nix/store/npf34d0v9za7snrrnsppp2mxvspd2jji-qtdeclarative-5.15.6/lib/libQt5Qml.so.5
#7  0x00007ffff7505633 in QQmlApplicationEnginePrivate::startLoad(QUrl const&, QByteArray const&, bool) ()
   from /nix/store/npf34d0v9za7snrrnsppp2mxvspd2jji-qtdeclarative-5.15.6/lib/libQt5Qml.so.5
#8  0x00007ffff75056fd in QQmlApplicationEngine::load(QUrl const&) () from /nix/store/npf34d0v9za7snrrnsppp2mxvspd2jji-qtdeclarative-5.15.6/lib/libQt5Qml.so.5
#9  0x000000000041099f in main ()
```
the other 3 threads appear to be event handlers idling in poll or futex_wait.

that line in main which calls `QQmlApplicationEngine::load` is:
```cpp
engine.load(QUrl(QStringLiteral("qrc:/content/ui/main.qml")));
```
stracing the app, i see no fs request for anything close to `content/ui/main.qml`. `QQmlDataBlob::SourceCodeData` hints that the resource file was compiled into the app. i don't see any similar [upstream](https://invent.kde.org/network/tokodon/-/issues/) issue. but it's hard for me to see what we could do wrong that would cause a _segfault_ here unless the nix wrappers somehow break the embedded resource file?
