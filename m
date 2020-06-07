From: "SCOTT-HAMILTON" <sgn.hamilton@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Lokalize: Init at 19.12.3
Date: Sun, 07 Jun 2020 14:37:06 +0000
Message-ID: <89743.patch.5ef0a464f915@nixpkgs.nixlore.dev>
In-Reply-To: <89743@nixpkgs.nixlore.dev>
References: <89743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89743/commits/5ef0a464f9150f33ea42f9869a9d0172f8742b61
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/default.nix  |  1 +
 pkgs/applications/kde/lokalize.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    | 11 +++++++----
 3 files changed, 36 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/applications/kde/lokalize.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 60df1f899ded..66aa04a08902 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -166,6 +166,7 @@ let
       libkomparediff2 = callPackage ./libkomparediff2.nix {};
       libksane = callPackage ./libksane.nix {};
       libksieve = callPackage ./libksieve.nix {};
+      lokalize = callPackage ./lokalize.nix { };
       mailcommon = callPackage ./mailcommon.nix {};
       mailimporter = callPackage ./mailimporter.nix {};
       marble = callPackage ./marble.nix {};
diff --git a/pkgs/applications/kde/lokalize.nix b/pkgs/applications/kde/lokalize.nix
new file mode 100644
index 000000000000..4e922fcf96ac
--- /dev/null
+++ b/pkgs/applications/kde/lokalize.nix
@@ -0,0 +1,28 @@
+{ mkDerivation
+, lib
+, fetchurl
+, cmake
+, pkg-config
+, extra-cmake-modules
+, qtbase
+, kactivities
+, hunspell
+, qtscript
+, kross
+}:
+mkDerivation {
+
+  name = "lokalize";
+
+  nativeBuildInputs = [ pkg-config extra-cmake-modules cmake  ];
+
+  buildInputs = [ kross qtscript hunspell kactivities qtbase ];
+
+  meta = with lib; {
+    description = "Computer-aided translation system that focuses on productivity and quality assurance";
+    license = licenses.gpl2Plus;
+    homepage = "https://kde.org/applications/en/development/org.kde.lokalize";
+    maintainers = with maintainers; [ shamilton ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5004ef6dba73..3e126c1dd6b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20394,10 +20394,13 @@ in
       recurseIntoAttrs (makeOverridable mkApplications attrs);
 
   inherit (kdeApplications)
-    akonadi akregator ark dolphin dragon elisa ffmpegthumbs filelight gwenview k3b
-    kaddressbook kate kcachegrind kcalc kcharselect kcolorchooser kdenlive kdf kdialog
-    keditbookmarks kfind kget kgpg khelpcenter kig kleopatra kmail kmix kmplot kolourpaint kompare konsole yakuake
-    kpkpass kitinerary kontact korganizer krdc krfb ksystemlog ktouch kwalletmanager marble minuet okular spectacle;
+    akonadi akregator ark bomber bovo dolphin dragon elisa ffmpegthumbs
+    filelight granatier gwenview k3b kaddressbook kapptemplate kate
+    kcachegrind kcalc kcharselect kcolorchooser kdenlive kdf kdialog
+    keditbookmarks kfind kget kgpg khelpcenter kig kitinerary kleopatra kmail
+    kmix kmplot kolourpaint kompare konsole kontact korganizer kpkpass krdc
+    krfb ksystemlog ktouch kwalletmanager lokalize marble minuet okular picmi
+    spectacle yakuake;
 
   okteta = libsForQt5.callPackage ../applications/editors/okteta { };
 
