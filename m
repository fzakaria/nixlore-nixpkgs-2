From: "Claudio Bley" <cbley@exa-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmodplug: Fix build on darwin
Date: Wed, 09 Dec 2020 09:15:55 +0000
Message-ID: <106430.patch.144e9c79e5ff@nixpkgs.nixlore.dev>
In-Reply-To: <106430@nixpkgs.nixlore.dev>
References: <106430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106430/commits/144e9c79e5ff747a5815e0589138aae000084ba0
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* removing the `-mmacosx-version-min` flag makes the build work again
* also fix the path to the `file` command in the configure script
  to fix the warning

```
./configure: line 7754: /usr/bin/file: No such file or directory
```
---
 pkgs/development/libraries/libmodplug/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libmodplug/default.nix b/pkgs/development/libraries/libmodplug/default.nix
index 231f18377e48..2d38a5021e51 100644
--- a/pkgs/development/libraries/libmodplug/default.nix
+++ b/pkgs/development/libraries/libmodplug/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, file }:
 
 let
   version = "0.8.9.0";
@@ -6,6 +6,12 @@ in stdenv.mkDerivation rec {
   pname = "libmodplug";
   inherit version;
 
+  preConfigure = ''
+     substituteInPlace configure \
+        --replace ' -mmacosx-version-min=10.5' "" \
+        --replace /usr/bin/file ${file}/bin/file
+  '';
+
   meta = with stdenv.lib; {
     description = "MOD playing library";
     homepage    = "http://modplug-xmms.sourceforge.net/";
