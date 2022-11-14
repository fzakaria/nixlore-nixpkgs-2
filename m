From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5.qtwayland: backport wayland bugfix for menus
Date: Mon, 14 Nov 2022 08:48:47 +0000
Message-ID: <201150.patch.9e562021bec1@nixpkgs.nixlore.dev>
In-Reply-To: <201150@nixpkgs.nixlore.dev>
References: <201150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201150/commits/9e562021bec18b91fea90bd4d6430223df5c345f
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch backports a bugfix[1] from QT6 to fix QT applications not
showing select options (or showing them somewhere completely else) when
using HiDPI screens.

Confirmed on my 27" WQHD screen that the issue is now gone with `wpa_gui`
and `vorta`.

[1] https://codereview.qt-project.org/c/qt/qtwayland/+/418303
---
 .../modules/qtwayland-menus-broken-fix.patch  | 63 +++++++++++++++++++
 .../libraries/qt-5/modules/qtwayland.nix      |  5 ++
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-5/modules/qtwayland-menus-broken-fix.patch

diff --git a/pkgs/development/libraries/qt-5/modules/qtwayland-menus-broken-fix.patch b/pkgs/development/libraries/qt-5/modules/qtwayland-menus-broken-fix.patch
new file mode 100644
index 000000000000..3bf71f6969dd
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/modules/qtwayland-menus-broken-fix.patch
@@ -0,0 +1,63 @@
+Backport of https://codereview.qt-project.org/c/qt/qtwayland/+/418303
+
+diff --git a/src/client/qwaylandintegration.cpp b/src/client/qwaylandintegration.cpp
+index fbf00c6..25b7c0b 100644
+--- a/src/client/qwaylandintegration.cpp
++++ b/src/client/qwaylandintegration.cpp
+@@ -117,6 +117,9 @@ QWaylandIntegration::QWaylandIntegration()
+         mFailed = true;
+         return;
+     }
++
++    QWaylandWindow::fixedToplevelPositions =
++            !qEnvironmentVariableIsSet("QT_WAYLAND_DISABLE_FIXED_POSITIONS");
+ #if QT_CONFIG(clipboard)
+     mClipboard.reset(new QWaylandClipboard(mDisplay.data()));
+ #endif
+diff --git a/src/client/qwaylandwindow.cpp b/src/client/qwaylandwindow.cpp
+index 71d0e94..66abff7 100644
+--- a/src/client/qwaylandwindow.cpp
++++ b/src/client/qwaylandwindow.cpp
+@@ -363,8 +363,13 @@ void QWaylandWindow::setGeometry_helper(const QRect &rect)
+     }
+ }
+ 
+-void QWaylandWindow::setGeometry(const QRect &rect)
++void QWaylandWindow::setGeometry(const QRect &r)
+ {
++    auto rect = r;
++    if (fixedToplevelPositions && !QPlatformWindow::parent() && window()->type() != Qt::Popup
++        && window()->type() != Qt::ToolTip) {
++        rect.moveTo(screen()->geometry().topLeft());
++    }
+     setGeometry_helper(rect);
+ 
+     if (window()->isVisible() && rect.isValid()) {
+@@ -1046,6 +1051,13 @@ void QWaylandWindow::handleScreensChanged()
+ 
+     QWindowSystemInterface::handleWindowScreenChanged(window(), newScreen->QPlatformScreen::screen());
+     mLastReportedScreen = newScreen;
++    if (fixedToplevelPositions && !QPlatformWindow::parent() && window()->type() != Qt::Popup
++        && window()->type() != Qt::ToolTip
++        && geometry().topLeft() != newScreen->geometry().topLeft()) {
++        auto geometry = this->geometry();
++        geometry.moveTo(newScreen->geometry().topLeft());
++        setGeometry(geometry);
++    }
+ 
+     int scale = newScreen->isPlaceholder() ? 1 : static_cast<QWaylandScreen *>(newScreen)->scale();
+     if (scale != mScale) {
+diff --git a/src/client/qwaylandwindow_p.h b/src/client/qwaylandwindow_p.h
+index ea3d199..487a91a 100644
+--- a/src/client/qwaylandwindow_p.h
++++ b/src/client/qwaylandwindow_p.h
+@@ -98,6 +98,9 @@ public:
+     QWaylandWindow(QWindow *window, QWaylandDisplay *display);
+     ~QWaylandWindow() override;
+ 
++    // Keep Toplevels position on the top left corner of their screen
++    static inline bool fixedToplevelPositions = true;
++
+     virtual WindowType windowType() const = 0;
+     virtual void ensureSize();
+     WId winId() const override;
diff --git a/pkgs/development/libraries/qt-5/modules/qtwayland.nix b/pkgs/development/libraries/qt-5/modules/qtwayland.nix
index e4870ec48463..fbf2b6ffb98d 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwayland.nix
@@ -11,6 +11,7 @@ qtModule {
     # wrapped executables from `wrapQtAppsHook` (see comment in patch for further
     # context).  Beware: shared among different Qt5 versions.
     ./qtwayland-app_id.patch
+
     # Backport of https://codereview.qt-project.org/c/qt/qtwayland/+/388338
     # Pulled from Fedora as they modified it to not apply to KDE as Plasma 5.x
     # doesn't behave properly with the patch applied. See the discussion at
@@ -19,5 +20,9 @@ qtModule {
       url = "https://src.fedoraproject.org/rpms/qt5-qtwayland/raw/46376bb00d4c3dd3db2e82ad7ca5301ce16ea4ab/f/0080-Client-set-constraint-adjustments-for-popups-in-xdg.patch";
       sha256 = "sha256-XP+noYCk8fUdA0ItCqMjV7lSXDlNdB7Az9q7NRpupHc=";
     })
+
+    # https://codereview.qt-project.org/c/qt/qtwayland/+/418303
+    # Fixes QT menus being broken for QT5 apps on Wayland.
+    ./qtwayland-menus-broken-fix.patch
   ];
 }
