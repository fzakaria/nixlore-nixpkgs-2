From: "Geraint Ballinger" <G3zz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus-glib refactor
Date: Wed, 07 Jun 2023 15:28:18 +0000
Message-ID: <236470.patch.e6598ac8553e@nixpkgs.nixlore.dev>
In-Reply-To: <236470@nixpkgs.nixlore.dev>
References: <236470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236470/commits/e6598ac8553e113af81e561fb31cd87d3841486d
X-GitHub-Login: G3zz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add getconf into nativeBuildInputs
---
 pkgs/development/libraries/dbus-glib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/dbus-glib/default.nix b/pkgs/development/libraries/dbus-glib/default.nix
index c6be0dd419db..4fe8db379450 100644
--- a/pkgs/development/libraries/dbus-glib/default.nix
+++ b/pkgs/development/libraries/dbus-glib/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, buildPackages
-, pkg-config, expat, gettext, libiconv, dbus, glib
+, pkg-config, expat, gettext, libiconv, dbus, glib, getconf
 }:
 
 stdenv.mkDerivation rec {
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "dev" "devdoc" ];
   outputBin = "dev";
 
-  nativeBuildInputs = [ pkg-config gettext glib ];
+  nativeBuildInputs = [ pkg-config gettext glib getconf ];
 
   buildInputs = [ expat libiconv ];
 
