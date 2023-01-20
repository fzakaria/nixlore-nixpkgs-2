From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mydumper: 0.13.1-1 -> 0.14.1-1
Date: Fri, 20 Jan 2023 07:46:12 +0000
Message-ID: <211010.c1398023642@nixpkgs.nixlore.dev>
In-Reply-To: <211010@nixpkgs.nixlore.dev>
References: <211010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211010#issuecomment-1398023642
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error running mydumper:
```
mydumper: error while loading shared libraries: libmariadb.so.3: cannot open shared object file: No such file or directory
```
Temporary fix
```diff
diff --git a/pkgs/tools/backup/mydumper/default.nix b/pkgs/tools/backup/mydumper/default.nix
index eee9c70fccc..bc484368d1b 100644
--- a/pkgs/tools/backup/mydumper/default.nix
+++ b/pkgs/tools/backup/mydumper/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , cmake
+, makeWrapper
 , pkg-config
 , glib
 , zlib
@@ -25,6 +26,7 @@ stdenv.mkDerivation rec {

   nativeBuildInputs = [
     cmake
+    makeWrapper
     pkg-config
   ];

@@ -40,6 +42,11 @@ stdenv.mkDerivation rec {
     "-DMYSQL_INCLUDE_DIR=${getDev libmysqlclient}/include/mysql"
   ];

+  postInstall = ''
+    wrapProgram $out/bin/mydumper --prefix LD_LIBRARY_PATH : "${libmysqlclient}/lib/mariadb"
+    wrapProgram $out/bin/myloader --prefix LD_LIBRARY_PATH : "${libmysqlclient}/lib/mariadb"
+  '';
+
   meta = with lib; {
     description = "High-perfomance MySQL backup tool";
     homepage = "https://github.com/maxbube/mydumper";

```
