From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] proxysql: don't reference openssl_3 explicitly
Date: Thu, 25 Aug 2022 11:52:37 +0000
Message-ID: <188284.patch.0df0cbff9482@nixpkgs.nixlore.dev>
In-Reply-To: <188284@nixpkgs.nixlore.dev>
References: <188284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188284/commits/0df0cbff9482893c5db2d6c98c372c9973ed4d8c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's the default now
---
 pkgs/servers/sql/proxysql/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/proxysql/default.nix b/pkgs/servers/sql/proxysql/default.nix
index f4c244e6632a..94d6e28c569b 100644
--- a/pkgs/servers/sql/proxysql/default.nix
+++ b/pkgs/servers/sql/proxysql/default.nix
@@ -20,7 +20,7 @@
 , libuuid
 , lz4
 , nlohmann_json
-, openssl_3
+, openssl
 , pcre
 , perl
 , python2
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     bison
-    (curl.override { openssl = openssl_3; })
+    curl
     flex
     gnutls
     libgcrypt
@@ -101,7 +101,7 @@ stdenv.mkDerivation rec {
         { f = "libev"; p = libev; }
         { f = "libinjection"; p = libinjection; }
         { f = "libmicrohttpd"; p = libmicrohttpd_0_9_70; }
-        { f = "libssl"; p = openssl_3; }
+        { f = "libssl"; p = openssl; }
         { f = "lz4"; p = lz4; }
         { f = "pcre"; p = pcre; }
         { f = "re2"; p = re2; }
