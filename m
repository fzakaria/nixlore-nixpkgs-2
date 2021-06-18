From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kmail: fix calling ext. applications
Date: Fri, 18 Jun 2021 09:47:49 +0000
Message-ID: <127332.patch.5941f109e89d@nixpkgs.nixlore.dev>
In-Reply-To: <127332@nixpkgs.nixlore.dev>
References: <127332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127332/commits/5941f109e89d3cbca48b440ee10cf4de36a87058
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KMail relies on quite a few external applications, such as:
- kaddressbook
- akonadiimportwizard
- accountwizard
- akonadiselftest

Without those, quite a few core functionalities of KMail aren't available, such as:
- adding a new account to KMail
- using the addressbook for sending a mail
- importing existing PIM data
- analyzing Akonadi issues

Fixed by adding those components to kmail's wrapper's PATH.

(cherry picked from commit a7d4733b751667306e310c7e86f5a41225f04b29)
---
 pkgs/applications/kde/kmail.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/kde/kmail.nix b/pkgs/applications/kde/kmail.nix
index 3f1b9f8f3c22..ed051d631b3c 100644
--- a/pkgs/applications/kde/kmail.nix
+++ b/pkgs/applications/kde/kmail.nix
@@ -1,8 +1,10 @@
 { mkDerivation
 , lib
 , akonadi
+, akonadi-import-wizard
 , akonadi-search
 , extra-cmake-modules
+, kaddressbook
 , kbookmarks
 , kcalutils
 , kcmutils
@@ -20,6 +22,7 @@
 , kinit
 , kio
 , kldap
+, kleopatra
 , kmail-account-wizard
 , kmailtransport
 , knotifications
@@ -40,6 +43,7 @@
 , libsecret
 , mailcommon
 , messagelib
+, pim-data-exporter
 , pim-sieve-editor
 , qtkeychain
 , qtscript
@@ -92,6 +96,14 @@ mkDerivation {
     qtkeychain
     qtscript
     qtwebengine
+    akonadi-import-wizard
+    kaddressbook
+    kleopatra
+    pim-data-exporter
   ];
   propagatedUserEnvPkgs = [ kdepim-runtime kwallet akonadi ];
+  postFixup = ''
+    wrapProgram "$out/bin/kmail" \
+      --prefix PATH : "${lib.makeBinPath [ akonadi akonadi-import-wizard kaddressbook kleopatra kmail-account-wizard pim-data-exporter ]}"
+  '';
 }
