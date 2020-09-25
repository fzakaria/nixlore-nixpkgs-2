From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] rsibreak: 0.12.8 -> 0.12.13
Date: Fri, 25 Sep 2020 21:53:56 +0000
Message-ID: <98791.c699173939@nixpkgs.nixlore.dev>
In-Reply-To: <98791@nixpkgs.nixlore.dev>
References: <98791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98791#issuecomment-699173939
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build, linux x86_64, with essentially the same error as before:
```
[100%] Linking CXX executable rsibreak
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/6x21i5pak2yak2sahnqi345f8dxb399m-attica-5.73.0/lib/libKF5Attica.so.5: undefined reference to `QNetworkRequest::QNetworkRequest()@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/scm78xxvxqpjhglkvwiylczn4hvg8vb3-sonnet-5.73.0/lib/libKF5SonnetUi.so.5.73.0: undefined reference to `QStringListModel::itemData(QModelIndex const&) const@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/1lgi88sbyp8sqzip7jfabg14jrsql93k-kcrash-5.73.0/lib/libKF5Crash.so.5.73.0: undefined reference to `qt_version_tag@Qt_5.14'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/3jgmhza33hl16x2bqp7iz7aismpxz95p-libdbusmenu-qt-0.9.3+16/lib/libdbusmenu-qt5.so.2: undefined reference to `QDBusAbstractInterface::doAsyncCall(QString const&, QVariant const*, unsigned long)@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/q6717vmbkbn70y3ddrxzk77n67z21b5q-kio-5.73.0/lib/libKF5KIOCore.so.5: undefined reference to `QSslError::staticMetaObject@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/pf044qaj3h5srbhvc4axhpqk3kjfw71c-karchive-5.73.0/lib/libKF5Archive.so.5: undefined reference to `QFileInfo::symLinkTarget() const@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/xdlfyg9b4blvnzmk9wzqfcm4cfhqmlvp-kwidgetsaddons-5.73.0/lib/libKF5WidgetsAddons.so.5.73.0: undefined reference to `QConicalGradient::~QConicalGradient()@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/apcy1fmvcy1z0rf7c060wmhmvpni8k3x-qtsvg-5.14.2/lib/libQt5Svg.so.5: undefined reference to `QTextStreamFunctions::endl(QTextStream&)@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/xdlfyg9b4blvnzmk9wzqfcm4cfhqmlvp-kwidgetsaddons-5.73.0/lib/libKF5WidgetsAddons.so.5.73.0: undefined reference to `QColor::darker(int) const@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/lhqp0i23sk701ya2g9radl8y5n8b7x37-kxmlgui-5.73.0/lib/libKF5XmlGui.so.5.73.0: undefined reference to `qt_resourceFeatureZlib@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/q6717vmbkbn70y3ddrxzk77n67z21b5q-kio-5.73.0/lib/libKF5KIOCore.so.5: undefined reference to `QFile::symLinkTarget(QString const&)@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/lhqp0i23sk701ya2g9radl8y5n8b7x37-kxmlgui-5.73.0/lib/libKF5XmlGui.so.5.73.0: undefined reference to `QCollator::QCollator()@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/lhqp0i23sk701ya2g9radl8y5n8b7x37-kxmlgui-5.73.0/lib/libKF5XmlGui.so.5.73.0: undefined reference to `QComboBox::textActivated(QString const&)@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/scm78xxvxqpjhglkvwiylczn4hvg8vb3-sonnet-5.73.0/lib/libKF5SonnetUi.so.5.73.0: undefined reference to `QStringListModel::moveRows(QModelIndex const&, int, int, QModelIndex const&, int)@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/xdlfyg9b4blvnzmk9wzqfcm4cfhqmlvp-kwidgetsaddons-5.73.0/lib/libKF5WidgetsAddons.so.5.73.0: undefined reference to `QWidget::screen() const@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/apcy1fmvcy1z0rf7c060wmhmvpni8k3x-qtsvg-5.14.2/lib/libQt5Svg.so.5: undefined reference to `QGradient::~QGradient()@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/xdlfyg9b4blvnzmk9wzqfcm4cfhqmlvp-kwidgetsaddons-5.73.0/lib/libKF5WidgetsAddons.so.5.73.0: undefined reference to `QColor::lighter(int) const@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/scm78xxvxqpjhglkvwiylczn4hvg8vb3-sonnet-5.73.0/lib/libKF5SonnetUi.so.5.73.0: undefined reference to `QStringListModel::setItemData(QModelIndex const&, QMap<int, QVariant> const&)@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/lhqp0i23sk701ya2g9radl8y5n8b7x37-kxmlgui-5.73.0/lib/libKF5XmlGui.so.5.73.0: undefined reference to `QtPrivate::argToQString(QStringView, unsigned long, QtPrivate::ArgBase const**)@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/apcy1fmvcy1z0rf7c060wmhmvpni8k3x-qtsvg-5.14.2/lib/libQt5Svg.so.5: undefined reference to `QFont::families() const@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/xdlfyg9b4blvnzmk9wzqfcm4cfhqmlvp-kwidgetsaddons-5.73.0/lib/libKF5WidgetsAddons.so.5.73.0: undefined reference to `QLinearGradient::~QLinearGradient()@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/n5a0qnp3z3b77an66y1g3d446bxybf89-kconfigwidgets-5.73.0/lib/libKF5ConfigWidgets.so.5.73.0: undefined reference to `QDBusAbstractInterface::doCall(QDBus::CallMode, QString const&, QVariant const*, unsigned long)@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/xdlfyg9b4blvnzmk9wzqfcm4cfhqmlvp-kwidgetsaddons-5.73.0/lib/libKF5WidgetsAddons.so.5.73.0: undefined reference to `QFutureInterfaceBase::mutex(int) const@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/apcy1fmvcy1z0rf7c060wmhmvpni8k3x-qtsvg-5.14.2/lib/libQt5Svg.so.5: undefined reference to `QFont::setFamilies(QStringList const&)@Qt_5'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /nix/store/xdlfyg9b4blvnzmk9wzqfcm4cfhqmlvp-kwidgetsaddons-5.73.0/lib/libKF5WidgetsAddons.so.5.73.0: undefined reference to `QRadialGradient::~QRadialGradient()@Qt_5'
collect2: error: ld returned 1 exit status
make[2]: *** [src/CMakeFiles/rsibreak.dir/build.make:119: src/rsibreak] Error 1
make[1]: *** [CMakeFiles/Makefile2:561: src/CMakeFiles/rsibreak.dir/all] Error 2
make: *** [Makefile:149: all] Error 2
```
I think you need to be looking further down the qt/kde stack for the fix this problem. There's clearly something that's been fixed in `master` that hasn't made it to `release-20.09`. The best way is probably to browse the evaluations of `master` in hydra (actually called `trunk` in hydra, https://hydra.nixos.org/jobset/nixpkgs/trunk, because...?), figure out at what point it started building again, and what change made that happen.
