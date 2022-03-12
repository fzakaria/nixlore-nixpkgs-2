From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vte: respect the global systemdSupport flag
Date: Sat, 12 Mar 2022 15:35:41 +0000
Message-ID: <163859.patch.1ef6492aa7b4@nixpkgs.nixlore.dev>
In-Reply-To: <163859@nixpkgs.nixlore.dev>
References: <163859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163859/commits/1ef6492aa7b48c86ff38c2624678859d6f1daba1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit allows to compile vte without systemd (-D_systemd=false)
if the systemdSupport attribute is set to false.  This can be done
globally in nixpkgs.conf, and is understood by other packages.  See
also PR #160972.
---
 pkgs/development/libraries/vte/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
index 0411086c78c3..13fa5cdfe1f8 100644
--- a/pkgs/development/libraries/vte/default.nix
+++ b/pkgs/development/libraries/vte/default.nix
@@ -21,6 +21,7 @@
 , zlib
 , icu
 , systemd
+, systemdSupport ? stdenv.hostPlatform.isLinux
 }:
 
 stdenv.mkDerivation rec {
@@ -45,6 +46,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  mesonFlags = lib.optionals (!systemdSupport) [ "-D_systemd=false" ];
+
   nativeBuildInputs = [
     gettext
     gobject-introspection
@@ -63,6 +66,7 @@ stdenv.mkDerivation rec {
     pcre2
     zlib
     icu
+  ] ++ lib.optionals systemdSupport [
     systemd
   ];
 
