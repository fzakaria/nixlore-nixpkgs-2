From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r20.03] sigil: 0.9.14 -> 0.9.16, addressing CVE-2019-14452
Date: Tue, 18 Aug 2020 20:44:46 +0000
Message-ID: <95583.c675710959@nixpkgs.nixlore.dev>
In-Reply-To: <95583@nixpkgs.nixlore.dev>
References: <95583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95583#issuecomment-675710959
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds, but segfaults for me.
```
Fontconfig warning: "/etc/fonts/2.11/fonts.conf", line 5: unknown element "description"
Fontconfig error: "/etc/fonts/2.11/fonts.conf", line 5: invalid attribute 'domain'
Fontconfig warning: "/etc/fonts/2.11/conf.d/10-hinting-slight.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/2.11/conf.d/10-scale-bitmap-fonts.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/2.11/conf.d/20-unhint-small-vera.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/2.11/conf.d/30-metric-aliases.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/2.11/conf.d/40-nonlatin.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/2.11/conf.d/45-generic.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/2.11/conf.d/45-latin.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/2.11/conf.d/49-sansserif.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/2.11/conf.d/51-local.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/2.11/conf.d/60-generic.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/2.11/conf.d/60-latin.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/2.11/conf.d/65-nonlatin.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/4arv3m974gnhl5jyry94bbhp25lv20cr-fontconfig-2.13.92/etc/fonts/conf.d/10-hinting-slight.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/4arv3m974gnhl5jyry94bbhp25lv20cr-fontconfig-2.13.92/etc/fonts/conf.d/10-scale-bitmap-fonts.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/4arv3m974gnhl5jyry94bbhp25lv20cr-fontconfig-2.13.92/etc/fonts/conf.d/20-unhint-small-vera.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/4arv3m974gnhl5jyry94bbhp25lv20cr-fontconfig-2.13.92/etc/fonts/conf.d/30-metric-aliases.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/4arv3m974gnhl5jyry94bbhp25lv20cr-fontconfig-2.13.92/etc/fonts/conf.d/40-nonlatin.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/4arv3m974gnhl5jyry94bbhp25lv20cr-fontconfig-2.13.92/etc/fonts/conf.d/45-generic.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/4arv3m974gnhl5jyry94bbhp25lv20cr-fontconfig-2.13.92/etc/fonts/conf.d/45-latin.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/4arv3m974gnhl5jyry94bbhp25lv20cr-fontconfig-2.13.92/etc/fonts/conf.d/49-sansserif.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/4arv3m974gnhl5jyry94bbhp25lv20cr-fontconfig-2.13.92/etc/fonts/conf.d/51-local.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/4arv3m974gnhl5jyry94bbhp25lv20cr-fontconfig-2.13.92/etc/fonts/conf.d/60-generic.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/4arv3m974gnhl5jyry94bbhp25lv20cr-fontconfig-2.13.92/etc/fonts/conf.d/60-latin.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/4arv3m974gnhl5jyry94bbhp25lv20cr-fontconfig-2.13.92/etc/fonts/conf.d/65-nonlatin.conf", line 4: unknown element "description"
Fontconfig error: Cannot load config file from /etc/fonts/2.11/fonts.conf
Fontconfig warning: FcPattern object width does not accept value [60 402)
Segmentation fault (core dumped)
```
```
Program received signal SIGSEGV, Segmentation fault.
0x00007fffef478eae in QGuiApplication::font() () from /nix/store/ldsisvmqar1hcdkc0pz4qqxgqs76a5r2-qtbase-5.12.7/lib/libQt5Gui.so.5
(gdb) bt full
#0  0x00007fffef478eae in QGuiApplication::font() () from /nix/store/ldsisvmqar1hcdkc0pz4qqxgqs76a5r2-qtbase-5.12.7/lib/libQt5Gui.so.5
No symbol table info available.
#1  0x00007fffef535651 in QFont::QFont() () from /nix/store/ldsisvmqar1hcdkc0pz4qqxgqs76a5r2-qtbase-5.12.7/lib/libQt5Gui.so.5
No symbol table info available.
#2  0x00007ffff754f34d in QWidgetPrivate::QWidgetPrivate(int) () from /nix/store/ldsisvmqar1hcdkc0pz4qqxgqs76a5r2-qtbase-5.12.7/lib/libQt5Widgets.so.5
No symbol table info available.
#3  0x00007ffff775aaca in QMessageBox::QMessageBox(QWidget*) () from /nix/store/ldsisvmqar1hcdkc0pz4qqxgqs76a5r2-qtbase-5.12.7/lib/libQt5Widgets.so.5
No symbol table info available.
#4  0x00000000006a1ecf in Utility::DisplayExceptionErrorDialog(QString const&) ()
No symbol table info available.
#5  0x0000000000536993 in MessageHandler(QtMsgType, QMessageLogContext const&, QString const&) ()
No symbol table info available.
#6  0x00007fffee823678 in ?? () from /nix/store/ldsisvmqar1hcdkc0pz4qqxgqs76a5r2-qtbase-5.12.7/lib/libQt5Core.so.5
No symbol table info available.
#7  0x00007fffee823799 in ?? () from /nix/store/ldsisvmqar1hcdkc0pz4qqxgqs76a5r2-qtbase-5.12.7/lib/libQt5Core.so.5
No symbol table info available.
#8  0x00007fffee7f3582 in QMessageLogger::fatal(char const*, ...) const () from /nix/store/ldsisvmqar1hcdkc0pz4qqxgqs76a5r2-qtbase-5.12.7/lib/libQt5Core.so.5
No symbol table info available.
#9  0x00007fffef47b8df in QGuiApplicationPrivate::createPlatformIntegration() () from /nix/store/ldsisvmqar1hcdkc0pz4qqxgqs76a5r2-qtbase-5.12.7/lib/libQt5Gui.so.5
No symbol table info available.
#10 0x00007fffef47c690 in QGuiApplicationPrivate::createEventDispatcher() () from /nix/store/ldsisvmqar1hcdkc0pz4qqxgqs76a5r2-qtbase-5.12.7/lib/libQt5Gui.so.5
No symbol table info available.
#11 0x00007fffeea01695 in QCoreApplicationPrivate::init() () from /nix/store/ldsisvmqar1hcdkc0pz4qqxgqs76a5r2-qtbase-5.12.7/lib/libQt5Core.so.5
No symbol table info available.
#12 0x00007fffef47e48f in QGuiApplicationPrivate::init() () from /nix/store/ldsisvmqar1hcdkc0pz4qqxgqs76a5r2-qtbase-5.12.7/lib/libQt5Gui.so.5
No symbol table info available.
#13 0x00007ffff752d4e9 in QApplicationPrivate::init() () from /nix/store/ldsisvmqar1hcdkc0pz4qqxgqs76a5r2-qtbase-5.12.7/lib/libQt5Widgets.so.5
No symbol table info available.
#14 0x000000000075c53e in MainApplication::MainApplication(int&, char**) ()
No symbol table info available.
#15 0x000000000050cb73 in main ()
No symbol table info available.
```
Result of `nixpkgs-review pr 95583` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:
- sigil
