From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evince: disable dvi support if cross-compiling
Date: Thu, 06 Apr 2023 02:38:00 +0000
Message-ID: <224930.patch.adf112ea45f8@nixpkgs.nixlore.dev>
In-Reply-To: <224930@nixpkgs.nixlore.dev>
References: <224930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224930/commits/adf112ea45f82c41914b792f8764df87d40ad5e7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing preventing cross compilation of evince is the fact
that one of its dependencies (texlive) cannot be cross-compiled.

Let's just omit DVI support in that scenario, rather than fail to
build completely.
---
 pkgs/desktops/gnome/core/evince/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/gnome/core/evince/default.nix b/pkgs/desktops/gnome/core/evince/default.nix
index d561ad6646a2..91454c99c8bb 100644
--- a/pkgs/desktops/gnome/core/evince/default.nix
+++ b/pkgs/desktops/gnome/core/evince/default.nix
@@ -37,6 +37,7 @@
 , supportMultimedia ? true # PDF multimedia
 , libgxps
 , supportXPS ? true # Open XML Paper Specification via libgxps
+, supportDvi ? stdenv.buildPlatform.canExecute stdenv.hostPlatform # texlive does not cross-compile
 , withLibsecret ? true
 }:
 
@@ -83,6 +84,7 @@ stdenv.mkDerivation rec {
     libxml2
     pango
     poppler
+  ] ++ lib.optionals supportDvi [
     texlive.bin.core # kpathsea for DVI support
   ] ++ lib.optionals withLibsecret [
     libsecret
@@ -100,6 +102,7 @@ stdenv.mkDerivation rec {
   mesonFlags = [
     "-Dnautilus=false"
     "-Dps=enabled"
+    (lib.mesonEnable "dvi" supportDvi)
   ] ++ lib.optionals (!withLibsecret) [
     "-Dkeyring=disabled"
   ] ++ lib.optionals (!supportMultimedia) [
