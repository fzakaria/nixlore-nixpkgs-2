From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt applications segfaults
Date: Tue, 04 Aug 2020 07:36:45 +0000
Message-ID: <94645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94645
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
Thread 1 ".telegram-deskt" received signal SIGSEGV, Segmentation fault.
0x00007fffe2f8c266 in ?? () from /nix/store/bwb21a1m1hxfm86pi80jpzyn5ifwsgy3-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/../../../../../9r23pd0gr7j8yda2la4ia74j08ji4mx4-qtbase-5.12.7/lib/libQt5XcbQpa.so.5
(gdb) bt
#0  0x00007fffe2f8c266 in ?? () from /nix/store/bwb21a1m1hxfm86pi80jpzyn5ifwsgy3-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/../../../../../9r23pd0gr7j8yda2la4ia74j08ji4mx4-qtbase-5.12.7/lib/libQt5XcbQpa.so.5
#1  0x00007ffff57f02b9 in ?? () from /nix/store/9r23pd0gr7j8yda2la4ia74j08ji4mx4-qtbase-5.12.7/lib/libQt5Gui.so.5
#2  0x00007ffff57f0482 in QFontDatabase::QFontDatabase() () from /nix/store/9r23pd0gr7j8yda2la4ia74j08ji4mx4-qtbase-5.12.7/lib/libQt5Gui.so.5
#3  0x0000000000a33750 in style::ResolveFont(unsigned int, int) ()
#4  0x0000000000a3419b in style::internal::FontData::FontData(int, unsigned int, int, style::internal::Font*) ()
#5  0x0000000000a343f7 in style::internal::Font::init(int, unsigned int, int, style::internal::Font*) ()
#6  0x00000000009a0192 in style::internal::init_style_basic(int) ()
#7  0x0000000000a2c04e in style::startManager(int) ()
#8  0x0000000000fdc3d5 in Core::Application::run() ()
#9  0x000000000101740a in Core::Sandbox::notifyOrInvoke(QObject*, QEvent*) ()
#10 0x0000000001017516 in Core::Sandbox::notify(QObject*, QEvent*) ()
#11 0x00007ffff50d5b12 in QCoreApplication::notifyInternal2(QObject*, QEvent*) () from /nix/store/9r23pd0gr7j8yda2la4ia74j08ji4mx4-qtbase-5.12.7/lib/libQt5Core.so.5
#12 0x00007ffff50d890c in QCoreApplicationPrivate::sendPostedEvents(QObject*, int, QThreadData*) () from /nix/store/9r23pd0gr7j8yda2la4ia74j08ji4mx4-qtbase-5.12.7/lib/libQt5Core.so.5
#13 0x00007ffff512c843 in ?? () from /nix/store/9r23pd0gr7j8yda2la4ia74j08ji4mx4-qtbase-5.12.7/lib/libQt5Core.so.5
#14 0x00007ffff0ddb45d in g_main_context_dispatch () from /nix/store/db25f4anb3q9v9pm9pwikxhjpb387p9a-glib-2.64.3/lib/libglib-2.0.so.0
#15 0x00007ffff0ddb6e0 in g_main_context_iterate.isra () from /nix/store/db25f4anb3q9v9pm9pwikxhjpb387p9a-glib-2.64.3/lib/libglib-2.0.so.0
#16 0x00007ffff0ddb76f in g_main_context_iteration () from /nix/store/db25f4anb3q9v9pm9pwikxhjpb387p9a-glib-2.64.3/lib/libglib-2.0.so.0
#17 0x00007ffff512be51 in QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) () from /nix/store/9r23pd0gr7j8yda2la4ia74j08ji4mx4-qtbase-5.12.7/lib/libQt5Core.so.5
#18 0x00007ffff50d470b in QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>) () from /nix/store/9r23pd0gr7j8yda2la4ia74j08ji4mx4-qtbase-5.12.7/lib/libQt5Core.so.5
#19 0x00007ffff50dc6f2 in QCoreApplication::exec() () from /nix/store/9r23pd0gr7j8yda2la4ia74j08ji4mx4-qtbase-5.12.7/lib/libQt5Core.so.5
#20 0x0000000001015f9b in Core::Sandbox::start() ()
#21 0x0000000001005cdb in Core::Launcher::executeApplication() ()
#22 0x0000000001005e18 in Core::Launcher::exec() ()
#23 0x0000000000662865 in main ()
```
**To Reproduce**
Steps to reproduce the behavior:
1. Install and run Telegram Desktop

**Notify maintainers**

@primeos

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.54, NixOS, 20.09.20200801.840c782 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20200721_ff314f1`
 - channels(root): `"nixos-20.09pre236721.840c782d507, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
There's my `flake.lock`: https://gist.github.com/suhr/46340b73129f85ef42f4c5eb5795227f

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94645
