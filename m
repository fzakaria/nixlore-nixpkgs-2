From: "est31" <est31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [21.05] (KDE Plasma) Network connections page just doesn't open
Date: Wed, 18 Aug 2021 09:54:09 +0000
Message-ID: <125545.c900980479@nixpkgs.nixlore.dev>
In-Reply-To: <125545@nixpkgs.nixlore.dev>
References: <125545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125545#issuecomment-900980479
X-GitHub-Login: est31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the issue on `21.11pre309163.23485f23ff8`.

By copying the file that the `kcmshell5` symlink points to to a file, opening it in an editor, and replacing the final line to make it it start gdb with `gdb -ex=r --args <arguments>`, I obtained the following backtrace:
```
0x00007ffff76ea1d0 in QQmlType::QQmlType(QQmlType const&) () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
(gdb) bt
#0  0x00007ffff76ea1d0 in QQmlType::QQmlType(QQmlType const&) () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#1  0x00007ffff77506df in ?? () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#2  0x00007ffff77532b4 in ?? () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#3  0x00007ffff7754162 in ?? () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#4  0x00007ffff774ee90 in ?? () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#5  0x00007ffff76a01c5 in ?? () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#6  0x00007ffff76a62e2 in ?? () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#7  0x00007ffff7693d65 in QQmlDataBlob::tryDone() () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#8  0x00007ffff76f2e75 in QQmlTypeLoader::setData(QQmlDataBlob*, QQmlDataBlob::SourceCodeData const&) () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#9  0x00007ffff76f35c2 in QQmlTypeLoader::setData(QQmlDataBlob*, QString const&) () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#10 0x00007ffff76f4970 in QQmlTypeLoader::loadThread(QQmlDataBlob*) () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#11 0x00007ffff76f4d9c in QQmlTypeLoader::load(QQmlDataBlob*, QQmlTypeLoader::Mode) () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#12 0x00007ffff76f5640 in QQmlTypeLoader::getType(QUrl const&, QQmlTypeLoader::Mode) () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#13 0x00007ffff76a5366 in ?? () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#14 0x00007ffff76a7f6d in ?? () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#15 0x00007ffff76f312a in QQmlTypeLoader::setData(QQmlDataBlob*, QQmlDataBlob::SourceCodeData const&) () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#16 0x00007ffff76f35c2 in QQmlTypeLoader::setData(QQmlDataBlob*, QString const&) () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#17 0x00007ffff76f4970 in QQmlTypeLoader::loadThread(QQmlDataBlob*) () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#18 0x00007ffff76afafd in ?? () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#19 0x00007ffff776c7df in ?? () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#20 0x00007ffff776cfb2 in ?? () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#21 0x00007ffff68f774f in QApplicationPrivate::notify_helper(QObject*, QEvent*) () from /nix/store/614w8kbp3izjdkr4dm0s11ac3s84rk50-qtbase-5.15.2/lib/libQt5Widgets.so.5
#22 0x00007ffff5c5d38a in QCoreApplication::notifyInternal2(QObject*, QEvent*) () from /nix/store/614w8kbp3izjdkr4dm0s11ac3s84rk50-qtbase-5.15.2/lib/libQt5Core.so.5
#23 0x00007ffff5c603d1 in QCoreApplicationPrivate::sendPostedEvents(QObject*, int, QThreadData*) () from /nix/store/614w8kbp3izjdkr4dm0s11ac3s84rk50-qtbase-5.15.2/lib/libQt5Core.so.5
#24 0x00007ffff5cb5e83 in ?? () from /nix/store/614w8kbp3izjdkr4dm0s11ac3s84rk50-qtbase-5.15.2/lib/libQt5Core.so.5
#25 0x00007ffff28e158b in g_main_context_dispatch () from /nix/store/4fzxscwhxb1q1jrxg0p3g5c9dgxvlp59-glib-2.68.3/lib/libglib-2.0.so.0
#26 0x00007ffff28e1838 in g_main_context_iterate.constprop () from /nix/store/4fzxscwhxb1q1jrxg0p3g5c9dgxvlp59-glib-2.68.3/lib/libglib-2.0.so.0
#27 0x00007ffff28e18ef in g_main_context_iteration () from /nix/store/4fzxscwhxb1q1jrxg0p3g5c9dgxvlp59-glib-2.68.3/lib/libglib-2.0.so.0
#28 0x00007ffff5cb54e0 in QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) () from /nix/store/614w8kbp3izjdkr4dm0s11ac3s84rk50-qtbase-5.15.2/lib/libQt5Core.so.5
#29 0x00007ffff5c5bd3b in QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>) () from /nix/store/614w8kbp3izjdkr4dm0s11ac3s84rk50-qtbase-5.15.2/lib/libQt5Core.so.5
#30 0x00007ffff5a69eeb in QThread::exec() () from /nix/store/614w8kbp3izjdkr4dm0s11ac3s84rk50-qtbase-5.15.2/lib/libQt5Core.so.5
#31 0x00007ffff776c475 in ?? () from /nix/store/fnn8pbyfm5zgrfibg7m0xknx5x1s9a95-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#32 0x00007ffff5a6b1b3 in ?? () from /nix/store/614w8kbp3izjdkr4dm0s11ac3s84rk50-qtbase-5.15.2/lib/libQt5Core.so.5
#33 0x00007ffff52b4d3e in start_thread () from /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/libpthread.so.0
#34 0x00007ffff559a43f in clone () from /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/libc.so.6
```
Maybe it's helpful.
