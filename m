From: "Artem Leshchev" <matshch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdepim-runtime: use XOAUTH2 SASL plugin from libkgapi
Date: Sun, 12 Jun 2022 14:25:33 +0000
Message-ID: <177410.patch.c7217fcdcd7f@nixpkgs.nixlore.dev>
In-Reply-To: <177410@nixpkgs.nixlore.dev>
References: <177410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177410/commits/c7217fcdcd7f520654e30c028846aeea8d573795
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some mail servers like Gmail [use SASL XOAUTH2 mechanism][1] to authenticate
clients with OAuth token instead of password. Unfortunately, Cyrus SASL
does not have authentication plugin for this mechanism out of the box,
so clients that use this library and want to authenticate at such mail
servers should bring their own plugin for XOAUTH2. KMail (or KDE PIM
in general) have such plugin as [part of LibKGAPI][2], and on FHS systems
LibKGAPI puts its plugin right next to other Cyrus SASL plugins, so it
can be picked up by library automatically. In NixOS, this plugin end up in
other directory, which has no references to it, so `akonadi_imap_resource`
fails with next error message when tries to authenticate at such mail servers:

    org.kde.pim.kimap: sasl_client_start failed with: -4 "SASL(-4): no mechanism available: No worthy mechs found"

In result, no mail is fetched (progress bar in KMail is stuck at 0%), and user
after reading logs is left wondering why no worthy mechs were found.

This commit sets `SASL_PATH` environment variable, so Cyrus SASL can find both
its own plugins and one provided by LibKGAPI. With this change, KMail can
successfully fetch mail from Gmail.

[1]: https://developers.google.com/gmail/imap/xoauth2-protocol#the_sasl_xoauth2_mechanism
[2]: https://github.com/KDE/libkgapi/tree/master/src/saslplugin
---
 pkgs/applications/kde/kdepim-runtime/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/kde/kdepim-runtime/default.nix b/pkgs/applications/kde/kdepim-runtime/default.nix
index 5c64d8826f68..22d004d29b62 100644
--- a/pkgs/applications/kde/kdepim-runtime/default.nix
+++ b/pkgs/applications/kde/kdepim-runtime/default.nix
@@ -3,7 +3,7 @@
   extra-cmake-modules, kdoctools,
   shared-mime-info,
   akonadi, akonadi-calendar, akonadi-contacts, akonadi-mime, akonadi-notes,
-  kholidays, kcalutils, kcontacts, kdav, kidentitymanagement,
+  cyrus_sasl, kholidays, kcalutils, kcontacts, kdav, kidentitymanagement,
   kimap, kldap, kmailtransport, kmbox, kmime, knotifications, knotifyconfig,
   pimcommon, libkgapi, libsecret,
   qca-qt5, qtkeychain, qtnetworkauth, qtspeech, qtwebengine, qtxmlpatterns,
@@ -23,4 +23,7 @@ mkDerivation {
     pimcommon libkgapi libsecret
     qca-qt5 qtkeychain qtnetworkauth qtspeech qtxmlpatterns
   ];
+  qtWrapperArgs = [
+    "--prefix SASL_PATH : ${cyrus_sasl}/lib/sasl2:${libkgapi}/lib/sasl2"
+  ];
 }
