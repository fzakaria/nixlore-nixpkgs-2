From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ktorrent is broken in 20.09
Date: Thu, 01 Oct 2020 11:28:24 +0000
Message-ID: <99260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99260
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

In 20.09 (0cfe5377e8993052f9b0dd56d058f8008af45bd9), ktorrent doesn't build:
```
[ 12%] Linking CXX executable ktupnptest
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/ivnpf4m0h71dr1553df4cq6bn2w9w51a-libktorrent-2.1.1/lib/libKF5Torrent.so.6.0.0: undefined reference to `QNetworkRequest::QNetworkRequest()@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/ivnpf4m0h71dr1553df4cq6bn2w9w51a-libktorrent-2.1.1/lib/libKF5Torrent.so.6.0.0: undefined reference to `qt_version_tag@Qt_5.14'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/q6717vmbkbn70y3ddrxzk77n67z21b5q-kio-5.73.0/lib/libKF5KIOCore.so.5.73.0: undefined reference to `QDBusAbstractInterface::doAsyncCall(QString const&, QVariant const*, unsigned long)@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/q6717vmbkbn70y3ddrxzk77n67z21b5q-kio-5.73.0/lib/libKF5KIOCore.so.5.73.0: undefined reference to `QSslError::staticMetaObject@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/xdlfyg9b4blvnzmk9wzqfcm4cfhqmlvp-kwidgetsaddons-5.73.0/lib/libKF5WidgetsAddons.so.5.73.0: undefined reference to `QConicalGradient::~QConicalGradient()@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/ivnpf4m0h71dr1553df4cq6bn2w9w51a-libktorrent-2.1.1/lib/libKF5Torrent.so.6.0.0: undefined reference to `QTextStreamFunctions::endl(QTextStream&)@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/xdlfyg9b4blvnzmk9wzqfcm4cfhqmlvp-kwidgetsaddons-5.73.0/lib/libKF5WidgetsAddons.so.5.73.0: undefined reference to `QColor::darker(int) const@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/3w04p9yhxc3qiign1hrhr1kxs4bf40w5-kiconthemes-5.73.0/lib/libKF5IconThemes.so.5: undefined reference to `qt_resourceFeatureZlib@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/q6717vmbkbn70y3ddrxzk77n67z21b5q-kio-5.73.0/lib/libKF5KIOCore.so.5.73.0: undefined reference to `QFile::symLinkTarget(QString const&)@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/r5xjy5mdcka3vcbm2njb4xwk8521qggw-kcompletion-5.73.0/lib/libKF5Completion.so.5.73.0: undefined reference to `QCollator::QCollator()@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/r5xjy5mdcka3vcbm2njb4xwk8521qggw-kcompletion-5.73.0/lib/libKF5Completion.so.5.73.0: undefined reference to `QComboBox::textActivated(QString const&)@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/q6717vmbkbn70y3ddrxzk77n67z21b5q-kio-5.73.0/lib/libKF5KIOWidgets.so.5.73.0: undefined reference to `QWidget::screen() const@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/apcy1fmvcy1z0rf7c060wmhmvpni8k3x-qtsvg-5.14.2/lib/libQt5Svg.so.5: undefined reference to `QGradient::~QGradient()@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/xdlfyg9b4blvnzmk9wzqfcm4cfhqmlvp-kwidgetsaddons-5.73.0/lib/libKF5WidgetsAddons.so.5.73.0: undefined reference to `QColor::lighter(int) const@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/q6717vmbkbn70y3ddrxzk77n67z21b5q-kio-5.73.0/lib/libKF5KIOWidgets.so.5.73.0: undefined reference to `QtPrivate::argToQString(QStringView, unsigned long, QtPrivate::ArgBase const**)@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/hd1fmzfib9wkf68iq1m5jhyr24ncc30b-solid-5.73.0/lib/libKF5Solid.so.5.73.0: undefined reference to `QFile::symLinkTarget() const@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/hd1fmzfib9wkf68iq1m5jhyr24ncc30b-solid-5.73.0/lib/libKF5Solid.so.5.73.0: undefined reference to `QDBusError::staticMetaObject@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/apcy1fmvcy1z0rf7c060wmhmvpni8k3x-qtsvg-5.14.2/lib/libQt5Svg.so.5: undefined reference to `QFont::families() const@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/xdlfyg9b4blvnzmk9wzqfcm4cfhqmlvp-kwidgetsaddons-5.73.0/lib/libKF5WidgetsAddons.so.5.73.0: undefined reference to `QLinearGradient::~QLinearGradient()@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/q6717vmbkbn70y3ddrxzk77n67z21b5q-kio-5.73.0/lib/libKF5KIOWidgets.so.5.73.0: undefined reference to `QDBusAbstractInterface::doCall(QDBus::CallMode, QString const&, QVariant const*, unsigned long)@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/q6717vmbkbn70y3ddrxzk77n67z21b5q-kio-5.73.0/lib/libKF5KIOWidgets.so.5.73.0: undefined reference to `QFutureInterfaceBase::mutex(int) const@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/apcy1fmvcy1z0rf7c060wmhmvpni8k3x-qtsvg-5.14.2/lib/libQt5Svg.so.5: undefined reference to `QFont::setFamilies(QStringList const&)@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/xdlfyg9b4blvnzmk9wzqfcm4cfhqmlvp-kwidgetsaddons-5.73.0/lib/libKF5WidgetsAddons.so.5.73.0: undefined reference to `QRadialGradient::~QRadialGradient()@Qt_5'
collect2: error: ld returned 1 exit status
make[2]: *** [ktupnptest/CMakeFiles/ktupnptest.dir/build.make:139: ktupnptest/ktupnptest] Error 1
make[1]: *** [CMakeFiles/Makefile2:1890: ktupnptest/CMakeFiles/ktupnptest.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 14%] Building CXX object libktcore/CMakeFiles/ktcore.dir/torrent/chunkbarrenderer.cpp.o
[ 14%] Building CXX object libktcore/CMakeFiles/ktcore.dir/torrent/jobtracker.cpp.o
[ 15%] Building CXX object libktcore/CMakeFiles/ktcore.dir/torrent/basicjobprogresswidget.cpp.o
[ 15%] Building CXX object libktcore/CMakeFiles/ktcore.dir/torrent/jobprogresswidget.cpp.o
[ 15%] Building CXX object libktcore/CMakeFiles/ktcore.dir/groups/group.cpp.o
[ 15%] Building CXX object libktcore/CMakeFiles/ktcore.dir/groups/torrentgroup.cpp.o
[ 16%] Building CXX object libktcore/CMakeFiles/ktcore.dir/groups/allgroup.cpp.o
[ 16%] Building CXX object libktcore/CMakeFiles/ktcore.dir/groups/ungroupedgroup.cpp.o
[ 16%] Building CXX object libktcore/CMakeFiles/ktcore.dir/groups/groupmanager.cpp.o
[ 17%] Building CXX object libktcore/CMakeFiles/ktcore.dir/groups/functiongroup.cpp.o
[ 17%] Building CXX object libktcore/CMakeFiles/ktcore.dir/dbus/dbus.cpp.o
[ 17%] Building CXX object libktcore/CMakeFiles/ktcore.dir/dbus/dbustorrent.cpp.o
/build/ktorrent-5.1.2/libktcore/torrent/chunkbarrenderer.cpp: In member function 'void kt::ChunkBarRenderer::drawMoreChunksThenPixels(QPainter*, const bt::BitSet&, const QColor&, const QRect&)':
/build/ktorrent-5.1.2/libktcore/torrent/chunkbarrenderer.cpp:104:30: warning: comparison of integer expressions of different signedness: 'bt::Uint32' {aka 'unsigned int'} and 'int' [-Wsign-compare]
  104 |         for (Uint32 i = 0; i < w; i++)
      |                            ~~^~~
[ 18%] Building CXX object libktcore/CMakeFiles/ktcore.dir/dbus/dbusgroup.cpp.o
[ 18%] Building CXX object libktcore/CMakeFiles/ktcore.dir/dbus/dbussettings.cpp.o
[ 18%] Building CXX object libktcore/CMakeFiles/ktcore.dir/dbus/dbustorrentfilestream.cpp.o
[ 19%] Building CXX object libktcore/CMakeFiles/ktcore.dir/gui/centralwidget.cpp.o
[ 19%] Building CXX object libktcore/CMakeFiles/ktcore.dir/gui/tabbarwidget.cpp.o
[ 19%] Building CXX object libktcore/CMakeFiles/ktcore.dir/gui/extender.cpp.o
[ 20%] Building CXX object libktcore/CMakeFiles/ktcore.dir/plugin/pluginmanager.cpp.o
[ 20%] Building CXX object libktcore/CMakeFiles/ktcore.dir/plugin/pluginactivity.cpp.o
[ 20%] Building CXX object libktcore/CMakeFiles/ktcore.dir/settings.cpp.o
[ 21%] Linking CXX shared library libktcore.so
[ 21%] Built target ktcore
make: *** [Makefile:149: all] Error 2
```
Might be resolved by #98657?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99260
