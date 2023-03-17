From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] mauikit-calendar: fix missing dependency specification
Date: Fri, 17 Mar 2023 23:17:05 +0000
Message-ID: <221733.patch.e61a9650eed5@nixpkgs.nixlore.dev>
In-Reply-To: <221733@nixpkgs.nixlore.dev>
References: <221733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221733/commits/e61a9650eed57e17e54e0b04aede7ecebe87f787
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/maui/default.nix            |  2 +-
 pkgs/applications/maui/mauikit-calendar.nix   | 36 -----------------
 .../add-akonadi-calendar.patch                | 10 +++++
 .../maui/mauikit-calendar/default.nix         | 40 +++++++++++++++++++
 4 files changed, 51 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/applications/maui/mauikit-calendar.nix
 create mode 100644 pkgs/applications/maui/mauikit-calendar/add-akonadi-calendar.patch
 create mode 100644 pkgs/applications/maui/mauikit-calendar/default.nix

diff --git a/pkgs/applications/maui/default.nix b/pkgs/applications/maui/default.nix
index b91f13d12594..3f5d1d499af5 100644
--- a/pkgs/applications/maui/default.nix
+++ b/pkgs/applications/maui/default.nix
@@ -60,7 +60,7 @@ let
       # libraries
       mauikit = callPackage ./mauikit.nix { };
       mauikit-accounts = callPackage ./mauikit-accounts.nix { };
-      mauikit-calendar = callPackage ./mauikit-calendar.nix { };
+      mauikit-calendar = callPackage ./mauikit-calendar { };
       mauikit-filebrowsing = callPackage ./mauikit-filebrowsing.nix { };
       mauikit-imagetools = callPackage ./mauikit-imagetools.nix { };
       mauikit-texteditor = callPackage ./mauikit-texteditor.nix { };
diff --git a/pkgs/applications/maui/mauikit-calendar.nix b/pkgs/applications/maui/mauikit-calendar.nix
deleted file mode 100644
index 508319f1616d..000000000000
--- a/pkgs/applications/maui/mauikit-calendar.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib
-, mkDerivation
-, cmake
-, extra-cmake-modules
-, mauikit
-, qtquickcontrols2
-, akonadi
-, akonadi-contacts
-, calendarsupport
-, eventviews
-}:
-
-mkDerivation {
-  pname = "mauikit-calendar";
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-  ];
-
-  buildInputs = [
-    akonadi
-    akonadi-contacts
-    calendarsupport
-    eventviews
-    mauikit
-    qtquickcontrols2
-  ];
-
-  meta = with lib; {
-    homepage = "https://invent.kde.org/maui/mauikit-calendar";
-    description = "Calendar support components for Maui applications";
-    license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ onny ];
-  };
-}
diff --git a/pkgs/applications/maui/mauikit-calendar/add-akonadi-calendar.patch b/pkgs/applications/maui/mauikit-calendar/add-akonadi-calendar.patch
new file mode 100644
index 000000000000..0feb15b615fe
--- /dev/null
+++ b/pkgs/applications/maui/mauikit-calendar/add-akonadi-calendar.patch
@@ -0,0 +1,10 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -89,6 +89,7 @@ set_package_properties(Qt5QuickCompiler PROPERTIES
+ find_package(MauiKit)
+
+ find_package(KF5Akonadi ${AKONADI_VERSION} CONFIG REQUIRED)
++find_package(KF5AkonadiCalendar ${AKONADI_VERSION} CONFIG REQUIRED)
+ find_package(KF5AkonadiContact ${AKONADI_CONTACT_VERSION} CONFIG REQUIRED)
+ find_package(KF5CalendarSupport ${CALENDARSUPPORT_LIB_VERSION} CONFIG REQUIRED)
+ find_package(KF5EventViews ${EVENTVIEW_LIB_VERSION} CONFIG REQUIRED)
\ No newline at end of file
diff --git a/pkgs/applications/maui/mauikit-calendar/default.nix b/pkgs/applications/maui/mauikit-calendar/default.nix
new file mode 100644
index 000000000000..e9ea61592c0d
--- /dev/null
+++ b/pkgs/applications/maui/mauikit-calendar/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, mkDerivation
+, cmake
+, extra-cmake-modules
+, mauikit
+, qtquickcontrols2
+, akonadi
+, akonadi-contacts
+, akonadi-calendar
+, calendarsupport
+, eventviews
+}:
+
+mkDerivation {
+  pname = "mauikit-calendar";
+
+  patches = [ ./add-akonadi-calendar.patch ];
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+  ];
+
+  buildInputs = [
+    akonadi
+    akonadi-contacts
+    akonadi-calendar
+    calendarsupport
+    eventviews
+    mauikit
+    qtquickcontrols2
+  ];
+
+  meta = with lib; {
+    homepage = "https://invent.kde.org/maui/mauikit-calendar";
+    description = "Calendar support components for Maui applications";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ onny ];
+  };
+}
