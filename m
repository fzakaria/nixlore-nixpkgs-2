From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mydumper: 0.13.1-1 -> 0.14.1-1
Date: Tue, 28 Feb 2023 14:15:57 +0000
Message-ID: <211010.c1448255631@nixpkgs.nixlore.dev>
In-Reply-To: <211010@nixpkgs.nixlore.dev>
References: <211010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211010#issuecomment-1448255631
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to add:
```diff
diff --git a/pkgs/tools/backup/mydumper/default.nix b/pkgs/tools/backup/mydumper/default.nix
index eee9c70fccc..0148ea837f6 100644
--- a/pkgs/tools/backup/mydumper/default.nix
+++ b/pkgs/tools/backup/mydumper/default.nix
@@ -5,6 +5,7 @@
 , pkg-config
 , glib
 , zlib
+, zstd
 , pcre
 , libmysqlclient
 , libressl
@ -31,6 +32,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     glib
     zlib
+    zstd
     pcre
     libmysqlclient
     libressl
@@ -38,6 +40,8 @@ stdenv.mkDerivation rec {

   cmakeFlags = [
     "-DMYSQL_INCLUDE_DIR=${getDev libmysqlclient}/include/mysql"
+    "-DCMAKE_SKIP_BUILD_RPATH=ON"
+    "-DWITH_ZSTD=ON"
   ];

   meta = with lib; {

```
