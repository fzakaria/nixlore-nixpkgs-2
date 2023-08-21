From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libavif: add pcre2 to fix cross
Date: Mon, 21 Aug 2023 20:28:00 +0000
Message-ID: <250610.patch.8b061865cb7f@nixpkgs.nixlore.dev>
In-Reply-To: <250610@nixpkgs.nixlore.dev>
References: <250610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250610/commits/8b061865cb7f604b37456a365a686fd428f75be8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libavif appears to require pcre2, which it can find (indirectly)
through the nativeBuildInputs for native builds.  For cross builds
we need to add it explicitly.

Error which this fixed:

```
-- Found PkgConfig: /nix/store/13a2qvyl3lfcw0i50kfzlry5apjagn9f-aarch64-unknown-linux-gnu-pkg-config-wrapper-0.29.2/bin/aarch64-unknown-linux-gnu-pkg-config (found version
"0.29.2")
-- Checking for one of the modules 'gdk-pixbuf-2.0'
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
```
---
 pkgs/development/libraries/libavif/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libavif/default.nix b/pkgs/development/libraries/libavif/default.nix
index eb8a8b1e3b542..d3a05ad291a0c 100644
--- a/pkgs/development/libraries/libavif/default.nix
+++ b/pkgs/development/libraries/libavif/default.nix
@@ -10,6 +10,7 @@
 , libyuv
 , gdk-pixbuf
 , makeWrapper
+, pcre2
 }:
 
 let
@@ -54,6 +55,7 @@ stdenv.mkDerivation rec {
     libjpeg
     dav1d
     libyuv
+    pcre2
   ];
 
   postPatch = ''
