From: "Servilio Afre Puentes" <servilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gajim: 1.7.3 -> 1.8.0
Date: Wed, 07 Jun 2023 19:37:44 +0000
Message-ID: <236505.patch.4d6ab91a4b07@nixpkgs.nixlore.dev>
In-Reply-To: <236505@nixpkgs.nixlore.dev>
References: <236505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236505/commits/4d6ab91a4b07bd748fb897c86a784e0b39450f77
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new version integrates OMEMO[1], removing the need for the
enableOmemoPluginDependencies parameter in the package.

Closes #235394

[1] https://gajim.org/post/2023-05-27-gajim-1.8.0-released/
---
 .../networking/instant-messengers/gajim/default.nix        | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/gajim/default.nix b/pkgs/applications/networking/instant-messengers/gajim/default.nix
index bc3269721b77..7de4977fc789 100644
--- a/pkgs/applications/networking/instant-messengers/gajim/default.nix
+++ b/pkgs/applications/networking/instant-messengers/gajim/default.nix
@@ -15,18 +15,17 @@
 , enableRST ? true, docutils
 , enableSpelling ? true, gspell
 , enableUPnP ? true, gupnp-igd
-, enableOmemoPluginDependencies ? true
 , enableAppIndicator ? true, libappindicator-gtk3
 , extraPythonPackages ? ps: []
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "gajim";
-  version = "1.7.3";
+  version = "1.8.0";
 
   src = fetchurl {
     url = "https://gajim.org/downloads/${lib.versions.majorMinor version}/gajim-${version}.tar.gz";
-    hash = "sha256-t8yzWfdsY8pXye7Dn5hME0bOHgf+MzuyVY3hweXc0xg=";
+    hash = "sha512-ckKQ3m1DiqzZKal1nXpxIGjDA8r5ACoacN3A6aoWOHBU0+TvrPhOztKPSe95dJx2TV/mf8sjw7rvOit3FN8hjg==";
   };
 
   format = "pyproject";
@@ -55,7 +54,7 @@ python3.pkgs.buildPythonApplication rec {
     nbxmpp pygobject3 dbus-python pillow css-parser precis-i18n keyring setuptools packaging gssapi
   ] ++ lib.optionals enableE2E [ pycrypto python-gnupg ]
     ++ lib.optional enableRST docutils
-    ++ lib.optionals enableOmemoPluginDependencies [ python-axolotl qrcode ]
+    ++ [ omemo-dr qrcode ]
     ++ extraPythonPackages python3.pkgs;
 
   nativeCheckInputs = [ xvfb-run dbus ];
