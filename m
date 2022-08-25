From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] obconf: add GSettings schemas path
Date: Thu, 25 Aug 2022 07:50:42 +0000
Message-ID: <188266.patch.3f682fbe4441@nixpkgs.nixlore.dev>
In-Reply-To: <188266@nixpkgs.nixlore.dev>
References: <188266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188266/commits/3f682fbe444169a7447050b8841278f8d58f64ec
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/obconf/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/X11/obconf/default.nix b/pkgs/tools/X11/obconf/default.nix
index 5ffef951d51a..8b6e12bd378d 100644
--- a/pkgs/tools/X11/obconf/default.nix
+++ b/pkgs/tools/X11/obconf/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchgit, autoreconfHook, pkg-config, gtk3, openbox,
-  imlib2, libxml2, libstartup_notification, makeWrapper, libSM }:
+  imlib2, libxml2, libstartup_notification, wrapGAppsHook, libSM }:
 
 stdenv.mkDerivation rec {
   pname = "obconf";
@@ -13,8 +13,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     autoreconfHook
-    makeWrapper
     pkg-config
+    wrapGAppsHook
   ];
 
   buildInputs = [
@@ -30,10 +30,6 @@ stdenv.mkDerivation rec {
     substituteInPlace configure.ac --replace 2.0.4 ${version}
   '';
 
-  postInstall = ''
-    wrapProgram $out/bin/obconf --prefix XDG_DATA_DIRS : ${openbox}/share/
-  '';
-
   meta = {
     description = "GUI configuration tool for openbox";
     homepage = "http://openbox.org/wiki/ObConf";
