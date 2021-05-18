From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] php.extensions: Use a PHP package with the required internalDeps
Date: Tue, 18 May 2021 15:46:28 +0000
Message-ID: <123535.patch.4eecbd646376@nixpkgs.nixlore.dev>
In-Reply-To: <123535@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535/commits/4eecbd646376e2c9b12cf68987d3e23f73b9361f
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building an extension, provide a PHP with the prerequisite
extensions loaded. This means more tests succeed / aren't skipped
because the extension fails to load.
---
 pkgs/top-level/php-packages.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 0f61402bb05e..921df5f4232f 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -200,6 +200,7 @@ lib.makeScope pkgs.newScope (self: with self; {
       , configureFlags ? [ "--enable-${name}" ]
       , internalDeps ? []
       , postPhpize ? ""
+      , preCheck ? ""
       , buildInputs ? []
       , zendExtension ? false
       , doCheck ? true
@@ -212,7 +213,13 @@ lib.makeScope pkgs.newScope (self: with self; {
       sourceRoot = "php-${php.version}/ext/${name}";
 
       enableParallelBuilding = true;
-      nativeBuildInputs = [ php.unwrapped autoconf pkg-config re2c ];
+      nativeBuildInputs = [
+        (php.unwrapped.withExtensions ({...}: internalDeps))
+        autoconf
+        pkg-config
+        re2c
+      ];
+
       inherit configureFlags internalDeps buildInputs
         zendExtension doCheck;
 
@@ -235,6 +242,10 @@ lib.makeScope pkgs.newScope (self: with self; {
           (dep: "mkdir -p ext; ln -s ${dep.dev}/include ext/${dep.extensionName}")
           internalDeps}
       '';
+      preCheck = ''
+        substituteInPlace Makefile --replace '|(zend_)?extension(_debug)?(_ts)?' ""
+        ${preCheck}
+      '';
       checkPhase = "runHook preCheck; echo n | make test; runHook postCheck";
       outputs = [ "out" "dev" ];
       installPhase = ''
@@ -379,8 +390,7 @@ lib.makeScope pkgs.newScope (self: with self; {
         ]; doCheck = false; }
       { name = "mysqli";
         internalDeps = [ php.extensions.mysqlnd ];
-        configureFlags = [ "--with-mysqli=mysqlnd" "--with-mysql-sock=/run/mysqld/mysqld.sock" ];
-        doCheck = false; }
+        configureFlags = [ "--with-mysqli=mysqlnd" "--with-mysql-sock=/run/mysqld/mysqld.sock" ]; }
       { name = "mysqlnd";
         buildInputs = [ zlib openssl ];
         # The configure script doesn't correctly add library link
@@ -552,7 +562,7 @@ lib.makeScope pkgs.newScope (self: with self; {
           ++ lib.optionals (lib.versionOlder php.version "7.4") [ "--with-libxml-dir=${libxml2.dev}" ]; }
       { name = "xsl";
         buildInputs = [ libxslt libxml2 ];
-        doCheck = lib.versionOlder php.version "8.0";
+        internalDeps = [ php.extensions.dom ];
         configureFlags = [ "--with-xsl=${libxslt.dev}" ]; }
       { name = "zend_test"; }
       { name = "zip";
