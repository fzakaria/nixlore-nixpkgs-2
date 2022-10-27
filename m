From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] enlightenment.econnman: add update script
Date: Thu, 27 Oct 2022 13:44:17 +0000
Message-ID: <198067.patch.cb91110cad6f@nixpkgs.nixlore.dev>
In-Reply-To: <198067@nixpkgs.nixlore.dev>
References: <198067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198067/commits/cb91110cad6f1616e801165f5c4cc110ba9afdc4
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/econnman/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/enlightenment/econnman/default.nix b/pkgs/desktops/enlightenment/econnman/default.nix
index 547e1c956dc9..228957de4ad1 100644
--- a/pkgs/desktops/enlightenment/econnman/default.nix
+++ b/pkgs/desktops/enlightenment/econnman/default.nix
@@ -6,6 +6,7 @@
 , dbus
 , efl
 , python3Packages
+, directoryListingUpdater
 }:
 
 stdenv.mkDerivation rec {
@@ -38,6 +39,8 @@ stdenv.mkDerivation rec {
     wrapPythonPrograms
   '';
 
+  passthru.updateScript = directoryListingUpdater { };
+
   meta = with lib; {
     description = "A user interface for the connman network connection manager";
     homepage = "https://enlightenment.org/";
