From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] deepin desktop environment: v20 -> v23Beta
Date: Thu, 26 Oct 2023 13:05:32 +0000
Message-ID: <257400.c1781085594@nixpkgs.nixlore.dev>
In-Reply-To: <257400@nixpkgs.nixlore.dev>
References: <257400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257400#issuecomment-1781085594
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 257400` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  2 packages failed to build:

- deepin.deepin-clone
- deepin.deepin-reader

  72 packages built:

- deepin.dde-account-faces
- deepin.dde-api
- deepin.dde-app-services
- deepin.dde-appearance
- deepin.dde-application-manager
- deepin.dde-calendar
- deepin.dde-clipboard
- deepin.dde-control-center
- deepin.dde-control-center.dev
- deepin.dde-daemon
- deepin.dde-device-formatter
- deepin.dde-dock
- deepin.dde-dock.dev
- deepin.dde-file-manager
- deepin.dde-gsettings-schemas
- deepin.dde-launcher
- deepin.dde-launchpad
- deepin.dde-network-core
- deepin.dde-polkit-agent
- deepin.dde-qt-dbus-factory
- deepin.dde-session
- deepin.dde-session-shell
- deepin.dde-session-shell.dev
- deepin.dde-session-ui
- deepin.dde-widgets
- deepin.deepin-album
- deepin.deepin-calculator
- deepin.deepin-camera
- deepin.deepin-compressor
- deepin.deepin-desktop-schemas
- deepin.deepin-desktop-theme
- deepin.deepin-draw
- deepin.deepin-editor
- deepin.deepin-image-viewer
- deepin.deepin-kwin
- deepin.deepin-kwin.dev
- deepin.deepin-movie-reborn
- deepin.deepin-movie-reborn.dev
- deepin.deepin-music
- deepin.deepin-ocr-plugin-manager
- deepin.deepin-pdfium
- deepin.deepin-picker
- deepin.deepin-pw-check
- deepin.deepin-screen-recorder
- deepin.deepin-screensaver
- deepin.deepin-service-manager
- deepin.deepin-shortcut-viewer
- deepin.deepin-system-monitor
- deepin.deepin-terminal
- deepin.deepin-turbo
- deepin.deepin-voice-note
- deepin.deepin-wallpapers
- deepin.dpa-ext-gnomekeyring
- deepin.dtkcommon
- deepin.dtkcore
- deepin.dtkcore.dev
- deepin.dtkcore.doc
- deepin.dtkdeclarative
- deepin.dtkdeclarative.dev
- deepin.dtkdeclarative.doc
- deepin.dtkgui
- deepin.dtkgui.dev
- deepin.dtkgui.doc
- deepin.dtkwidget
- deepin.dtkwidget.dev
- deepin.dtkwidget.doc
- deepin.dwayland
- deepin.image-editor
- deepin.qt5integration
- deepin.qt5platform-plugins
- deepin.startdde
- deepin.util-dfm

From `deepin.deepin-clone`:
```
/build/source/app/src/main.cpp: In function 'int main(int, char**)':
/build/source/app/src/main.cpp:100:9: error: 'logger' was not declared in this scope; did you mean 'dlogger'?
  100 |         logger->registerAppender(rollingFileAppender);
      |         ^~~~~~
      |         dlogger
/build/source/app/src/main.cpp:179:5: error: 'logger' was not declared in this scope; did you mean 'dlogger'?
  179 |     logger->registerCategoryAppender("deepin.ghost", consoleAppender);
      |     ^~~~~~
      |     dlogger
```
From `deepin.deepin-reader`:
```
sidebar/BookMarkWidget.cpp: In member function 'void BookMarkWidget::initWidget()':
sidebar/BookMarkWidget.cpp:36:13: error: 'DGuiApplicationHelper' has not been declared
   36 |     connect(DGuiApplicationHelper::instance(), &DGuiApplicationHelper::themeTypeChanged, this, &BookMarkWidget::onUpdateTheme);
      |             ^~~~~~~~~~~~~~~~~~~~~
sidebar/BookMarkWidget.cpp:36:49: error: 'DGuiApplicationHelper' has not been declared
   36 |     connect(DGuiApplicationHelper::instance(), &DGuiApplicationHelper::themeTypeChanged, this, &BookMarkWidget::onUpdateTheme);
      |                                                 ^~~~~~~~~~~~~~~~~~~~~
sidebar/BookMarkWidget.cpp: In member function 'void BookMarkWidget::onUpdateTheme()':
sidebar/BookMarkWidget.cpp:193:5: error: 'DPalette' was not declared in this scope; did you mean 'Dtk::Gui::DPalette'?
  193 |     DPalette plt = Dtk::Gui::DGuiApplicationHelper::instance()->applicationPalette();
      |     ^~~~~~~~
      |     Dtk::Gui::DPalette
In file included from /nix/store/mq52m0jfc9abqhzlpx8i91ml30cg7yd7-dtkgui-5.6.17-dev/include/dtk5/DGui/DPalette:1,
                 from /nix/store/w439na2kjq604k7pkyf27h8299lb0w4y-dtkwidget-5.6.17-dev/include/dtk5/DWidget/dstyleditemdelegate.h:10,
                 from /nix/store/w439na2kjq604k7pkyf27h8299lb0w4y-dtkwidget-5.6.17-dev/include/dtk5/DWidget/DStyledItemDelegate:1,
                 from /nix/store/w439na2kjq604k7pkyf27h8299lb0w4y-dtkwidget-5.6.17-dev/include/dtk5/DWidget/dlistview.h:11,
                 from /nix/store/w439na2kjq604k7pkyf27h8299lb0w4y-dtkwidget-5.6.17-dev/include/dtk5/DWidget/DListView:1,
                 from sidebar/SideBarImageListview.h:9,
                 from sidebar/BookMarkWidget.cpp:8:
/nix/store/mq52m0jfc9abqhzlpx8i91ml30cg7yd7-dtkgui-5.6.17-dev/include/dtk5/DGui/dpalette.h:16:7: note: 'Dtk::Gui::DPalette' declared here
   16 | class DPalette : public QPalette
      |       ^~~~~~~~
sidebar/BookMarkWidget.cpp:194:5: error: 'plt' was not declared in this scope
  194 |     plt.setColor(Dtk::Gui::DPalette::Background, plt.color(Dtk::Gui::DPalette::Base));
      |     ^~~
```
