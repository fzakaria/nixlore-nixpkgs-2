From: "Charlie Hanley" <charles.scott.hanley+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] blink and deps: apply suggested changes from code review
Date: Mon, 06 Sep 2021 19:13:18 +0000
Message-ID: <136924.patch.7e48cc9be6a3@nixpkgs.nixlore.dev>
In-Reply-To: <136924@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924/commits/7e48cc9be6a3e8d51f2938945990962487957634
X-GitHub-Login: charlieshanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/blink/default.nix   | 11 +++++------
 .../python-modules/python3-gnutls/default.nix         |  2 --
 .../python-modules/python3-msrplib/default.nix        |  2 --
 .../python-modules/python3-otr/default.nix            |  2 +-
 4 files changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/blink/default.nix b/pkgs/applications/networking/instant-messengers/blink/default.nix
index 260b2117e60a..95f204135a23 100644
--- a/pkgs/applications/networking/instant-messengers/blink/default.nix
+++ b/pkgs/applications/networking/instant-messengers/blink/default.nix
@@ -1,5 +1,5 @@
-{ lib, python3, libvncserver, xorg, makeDesktopItem, mkDerivationWith
-, fetchdarcs, callPackage }:
+{ lib, python3, libvncserver, xorg, makeDesktopItem, copyDesktopItems
+, mkDerivationWith, fetchdarcs, callPackage }:
 
 with python3.pkgs;
 mkDerivationWith buildPythonApplication rec {
@@ -23,6 +23,7 @@ mkDerivationWith buildPythonApplication rec {
 
   nativeBuildInputs = [
     cython
+    copyDesktopItems
   ];
 
   buildInputs = [
@@ -40,13 +41,11 @@ mkDerivationWith buildPythonApplication rec {
   '';
 
   postInstall = ''
-    ln -s "${desktopItem}/share/applications" "$out/share/applications"
-
     mkdir -p "$out/share/pixmaps"
     cp "$out"/share/blink/icons/blink.* "$out/share/pixmaps"
   '';
 
-  desktopItem = makeDesktopItem {
+  desktopItems = [ (makeDesktopItem {
     name = "Blink";
     desktopName = "Blink";
     genericName = "SIP client";
@@ -57,7 +56,7 @@ mkDerivationWith buildPythonApplication rec {
     startupNotify = false;
     terminal = false;
     categories = "Qt;Network;Telephony";
-  };
+  }) ];
 
   meta = with lib; {
     homepage = "https://icanblink.com/";
diff --git a/pkgs/development/python-modules/python3-gnutls/default.nix b/pkgs/development/python-modules/python3-gnutls/default.nix
index 33f8a360bbb9..629627dedef2 100644
--- a/pkgs/development/python-modules/python3-gnutls/default.nix
+++ b/pkgs/development/python-modules/python3-gnutls/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ twisted pyopenssl service-identity ];
 
-  buildInputs = [ ];
-
   patches = [ ./libgnutls-path.patch ];
   postPatch = ''
     sed -i 's|@gnutlslib@|'"${lib.getLib gnutls}/lib"'|g' gnutls/library/__init__.py
diff --git a/pkgs/development/python-modules/python3-msrplib/default.nix b/pkgs/development/python-modules/python3-msrplib/default.nix
index b1ffd5d0e0aa..01e5f4cf4698 100644
--- a/pkgs/development/python-modules/python3-msrplib/default.nix
+++ b/pkgs/development/python-modules/python3-msrplib/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ python3-application python3-gnutls python3-eventlib twisted zope_interface ];
 
-  buildInputs = [ ];
-
   meta = with lib; {
     description = "Message Session Relay Protocol (MSRP)";
     homepage = "https://github.com/AGProjects/python3-msrplib";
diff --git a/pkgs/development/python-modules/python3-otr/default.nix b/pkgs/development/python-modules/python3-otr/default.nix
index 0ff25e144579..bf0561d8d4a4 100644
--- a/pkgs/development/python-modules/python3-otr/default.nix
+++ b/pkgs/development/python-modules/python3-otr/default.nix
@@ -1,5 +1,5 @@
 { lib, fetchFromGitHub, buildPythonPackage, isPy3k, zope_interface
-, python3-application, cryptography,  gmpy2 }:
+, python3-application, cryptography, gmpy2 }:
 
 buildPythonPackage rec {
   pname = "python3-otr";
