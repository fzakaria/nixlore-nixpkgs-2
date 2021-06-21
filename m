From: "Trolli Schmittlauch" <t.schmittlauch+nixos@orlives.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kmail, kontact: wrap external executable dependencies
Date: Mon, 21 Jun 2021 23:59:50 +0000
Message-ID: <127728.patch.b9dbc375c569@nixpkgs.nixlore.dev>
In-Reply-To: <127728@nixpkgs.nixlore.dev>
References: <127728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127728/commits/b9dbc375c56901baaf9063f8e0afb61eeb712308
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follow-up to #108824

It turns out that the wrapping done for each KDE PIM component needs to
be done for the component itself as well as for kontact, which then
aggregates all of these components as KParts.
This commit introuduces specifying these wrapping dependencies in a
separate file to make them available for import from their respective
derivations.
It is designed to be extendable in case other PIM components turn out to
require external executables as well.
---
 pkgs/applications/kde/default.nix              |  4 ++--
 pkgs/applications/kde/kmail.nix                | 18 ++++++------------
 pkgs/applications/kde/kontact.nix              | 13 +++++++++++--
 .../kde/pimExternalApplications.nix            | 18 ++++++++++++++++++
 4 files changed, 37 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/applications/kde/pimExternalApplications.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 686007588410..9248a43ab5cb 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -146,7 +146,7 @@ let
       klines = callPackage ./klines.nix {};
       kmag = callPackage ./kmag.nix {};
       kmahjongg = callPackage ./kmahjongg.nix {};
-      kmail = callPackage ./kmail.nix {};
+      kmail = callPackage ./kmail.nix {pimExternalApplications = callPackage ./pimExternalApplications.nix {};};
       kmail-account-wizard = callPackage ./kmail-account-wizard.nix {};
       kmailtransport = callPackage ./kmailtransport.nix {};
       kmbox = callPackage ./kmbox.nix {};
@@ -163,7 +163,7 @@ let
       kolourpaint = callPackage ./kolourpaint.nix {};
       kompare = callPackage ./kompare.nix {};
       konsole = callPackage ./konsole.nix {};
-      kontact = callPackage ./kontact.nix {};
+      kontact = callPackage ./kontact.nix {pimExternalApplications = callPackage ./pimExternalApplications.nix {};};
       kontactinterface = callPackage ./kontactinterface.nix {};
       konquest = callPackage ./konquest.nix {};
       konqueror = callPackage ./konqueror.nix {};
diff --git a/pkgs/applications/kde/kmail.nix b/pkgs/applications/kde/kmail.nix
index 1a33eb2fe203..578033d91fd0 100644
--- a/pkgs/applications/kde/kmail.nix
+++ b/pkgs/applications/kde/kmail.nix
@@ -1,10 +1,8 @@
 { mkDerivation
 , lib
 , akonadi
-, akonadi-import-wizard
 , akonadi-search
 , extra-cmake-modules
-, kaddressbook
 , kbookmarks
 , kcalutils
 , kcmutils
@@ -22,8 +20,6 @@
 , kinit
 , kio
 , kldap
-, kleopatra
-, kmail-account-wizard
 , kmailtransport
 , knotifications
 , knotifyconfig
@@ -43,11 +39,13 @@
 , libsecret
 , mailcommon
 , messagelib
-, pim-data-exporter
 , pim-sieve-editor
 , qtkeychain
 , qtscript
 , qtwebengine
+# external applications needing to be called are specified in an external file,
+# such that they can be re-used by `kontact`
+, pimExternalApplications
 }:
 
 mkDerivation {
@@ -73,7 +71,6 @@ mkDerivation {
     kinit
     kio
     kldap
-    kmail-account-wizard
     kmailtransport
     knotifications
     knotifyconfig
@@ -96,15 +93,12 @@ mkDerivation {
     qtkeychain
     qtscript
     qtwebengine
-    akonadi-import-wizard
-    kaddressbook
-    kleopatra
-    pim-data-exporter
-  ];
+  ]
+  ++ pimExternalApplications.kmailApplications;
   outputs = [ "out" "doc" ];
   propagatedUserEnvPkgs = [ kdepim-runtime kwallet akonadi ];
   postFixup = ''
     wrapProgram "$out/bin/kmail" \
-      --prefix PATH : "${lib.makeBinPath [ akonadi akonadi-import-wizard kaddressbook kleopatra kmail-account-wizard pim-data-exporter ]}"
+      --prefix PATH : "${lib.makeBinPath pimExternalApplications.kmailApplications}"
   '';
 }
diff --git a/pkgs/applications/kde/kontact.nix b/pkgs/applications/kde/kontact.nix
index 801c6845e409..e39ca3dc0bfe 100644
--- a/pkgs/applications/kde/kontact.nix
+++ b/pkgs/applications/kde/kontact.nix
@@ -4,7 +4,9 @@
   qtwebengine,
   kcmutils, kcrash, kdbusaddons, kparts, kwindowsystem,
   akonadi, grantleetheme, kontactinterface, kpimtextedit,
-  mailcommon, libkdepim, pimcommon
+  mailcommon, libkdepim, pimcommon,
+  # some PIM applications embedded by Kontact need to call external executables
+  pimExternalApplications
 }:
 
 mkDerivation {
@@ -19,5 +21,12 @@ mkDerivation {
     kcmutils kcrash kdbusaddons kparts kwindowsystem
     akonadi grantleetheme kontactinterface kpimtextedit
     mailcommon libkdepim pimcommon
-  ];
+  ]
+  ++ pimExternalApplications.kmailApplications;
+  # create wrapper for being able to call external executables,
+  # please concatenate the external dependencies of all PIM components specified in `pimExternalApplications`
+  postFixup = ''
+    wrapProgram "$out/bin/kontact" \
+    --prefix PATH : "${lib.makeBinPath ([] ++ pimExternalApplications.kmailApplications)}"
+    '';
 }
diff --git a/pkgs/applications/kde/pimExternalApplications.nix b/pkgs/applications/kde/pimExternalApplications.nix
new file mode 100644
index 000000000000..1aed8089262a
--- /dev/null
+++ b/pkgs/applications/kde/pimExternalApplications.nix
@@ -0,0 +1,18 @@
+# Some PIM applications need to call external executables and thus need to be wrapped.
+# As these components are also used as a part of `kontact`, they need to be added to its
+# wrapper as well. To avoid duplication, these dependencies are defined in this separate file.
+# If any application turns out to require calling external applications, please specify them
+# in the respective attribute and adjust their derivation, as well as `kontact.nix` accordingly.
+{ akonadi
+, akonadi-import-wizard
+, kaddressbook
+, kleopatra
+, kmail-account-wizard
+, pim-data-exporter
+}:
+
+{
+  kmailApplications = [ akonadi akonadi-import-wizard kaddressbook kleopatra kmail-account-wizard pim-data-exporter ];
+  # further applications:
+  #korganizerApplications = [];
+}
