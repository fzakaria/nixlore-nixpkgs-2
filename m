From: "Kenny Ballou" <kb@devnulllabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] akonadi-calendar-tools: init 20.12.3
Date: Fri, 07 May 2021 16:02:09 +0000
Message-ID: <122040.patch.7a545e1744c0@nixpkgs.nixlore.dev>
In-Reply-To: <122040@nixpkgs.nixlore.dev>
References: <122040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122040/commits/7a545e1744c07aa548f7d2e8de2a68295898df32
X-GitHub-Login: kennyballou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Borrowing expressions from a stalled/stale PR: NixOS/nixpkgs#98212.

Co-authored-by: freezeboy <freezeboy@users.noreply.github.com>
Signed-off-by: Kenny Ballou <kb@devnulllabs.io>
---
 .../kde/akonadi-calendar-tools.nix            | 24 +++++++++++++++++++
 pkgs/applications/kde/default.nix             |  1 +
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/kde/akonadi-calendar-tools.nix

diff --git a/pkgs/applications/kde/akonadi-calendar-tools.nix b/pkgs/applications/kde/akonadi-calendar-tools.nix
new file mode 100644
index 000000000000..64fe3e1f4388
--- /dev/null
+++ b/pkgs/applications/kde/akonadi-calendar-tools.nix
@@ -0,0 +1,24 @@
+{ mkDerivation
+, lib
+, extra-cmake-modules
+, kdoctools
+, akonadi
+, calendarsupport
+}:
+
+mkDerivation {
+  pname = "akonadi-calendar-tools";
+  meta = {
+    homepage = "https://github.com/KDE/akonadi-calendar-tools";
+    description = "Console applications and utilities for managing calendars in Akonadi";
+    license = with lib.licenses; [ gpl2Plus cc0 ];
+    maintainers = with lib.maintainers; [ kennyballou ];
+    platforms = lib.platforms.linux;
+  };
+  nativeBuildInputs = [ extra-cmake-modules kdoctools ];
+  propagatedBuildInputs = [
+    akonadi
+    calendarsupport
+  ];
+  outputs = [ "out" "dev" ];
+}
diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index f8719c353b0a..c94f34521599 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -62,6 +62,7 @@ let
     in {
       akonadi = callPackage ./akonadi {};
       akonadi-calendar = callPackage ./akonadi-calendar.nix {};
+      akonadi-calendar-tools = callPackage ./akonadi-calendar-tools.nix {};
       akonadi-contacts = callPackage ./akonadi-contacts.nix {};
       akonadi-import-wizard = callPackage ./akonadi-import-wizard.nix {};
       akonadi-mime = callPackage ./akonadi-mime.nix {};
