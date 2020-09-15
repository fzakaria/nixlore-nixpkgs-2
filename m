From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjson-rpc-cpp: 0.7.0 -> 1.3.0, fix build
Date: Tue, 15 Sep 2020 21:19:56 +0000
Message-ID: <98072.patch.a6866b6b31bd@nixpkgs.nixlore.dev>
In-Reply-To: <98072@nixpkgs.nixlore.dev>
References: <98072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98072/commits/a6866b6b31bd62425c2ced5fc3ef5e3e2892a607
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

include patch in-tree as its origin, an unmerged github PR, is not
necessarily stable
---
 .../libraries/libjson-rpc-cpp/default.nix     | 37 +++++++--
 .../microhttpd-mhd-result.patch               | 79 +++++++++++++++++++
 2 files changed, 109 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/libraries/libjson-rpc-cpp/microhttpd-mhd-result.patch

diff --git a/pkgs/development/libraries/libjson-rpc-cpp/default.nix b/pkgs/development/libraries/libjson-rpc-cpp/default.nix
index 03d77c11bec3..5633711394f3 100644
--- a/pkgs/development/libraries/libjson-rpc-cpp/default.nix
+++ b/pkgs/development/libraries/libjson-rpc-cpp/default.nix
@@ -1,19 +1,33 @@
-{ stdenv, fetchFromGitHub, cmake, jsoncpp, argtable, curl, libmicrohttpd
-, doxygen, catch, pkgconfig
+{ stdenv
+, fetchFromGitHub
+, fetchpatch
+, cmake
+, argtable
+, catch2
+, curl
+, doxygen
+, hiredis
+, jsoncpp
+, libmicrohttpd
+, pkgconfig
 }:
 
 stdenv.mkDerivation rec {
   pname = "libjson-rpc-cpp";
-  version = "0.7.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "cinemast";
     repo = "libjson-rpc-cpp";
-    sha256 = "07bg4nyvx0yyhy8c4x9i22kwqpx5jlv36dvpabgbb46ayyndhr7a";
+    sha256 = "1p5kb2dij1ycimkpx6n097y83imj1vlhss1r5vq9lcjzm65a81hh";
     rev = "v${version}";
   };
 
-  NIX_CFLAGS_COMPILE = "-I${catch}/include/catch";
+  patches = [
+    ./microhttpd-mhd-result.patch
+  ];
+
+  NIX_CFLAGS_COMPILE = "-I${catch2}/include/catch2";
 
   postPatch = ''
     for f in cmake/FindArgtable.cmake \
@@ -45,7 +59,7 @@ stdenv.mkDerivation rec {
 
     make install
 
-    sed -i -re "s#-([LI]).*/Build/Install(.*)#-\1$out\2#g" Install/lib/pkgconfig/*.pc
+    sed -i -re "s#-([LI]).*/Build/Install(.*)#-\1$out\2#g" Install/lib*/pkgconfig/*.pc
     for f in Install/lib/*.so* $(find Install/bin -executable -type f); do
       fixRunPath $f
     done
@@ -54,7 +68,16 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ cmake jsoncpp argtable curl libmicrohttpd doxygen catch ];
+  buildInputs = [
+    cmake
+    argtable
+    catch2
+    curl
+    doxygen
+    hiredis
+    jsoncpp
+    libmicrohttpd
+  ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/development/libraries/libjson-rpc-cpp/microhttpd-mhd-result.patch b/pkgs/development/libraries/libjson-rpc-cpp/microhttpd-mhd-result.patch
new file mode 100644
index 000000000000..2526fa8d7f0f
--- /dev/null
+++ b/pkgs/development/libraries/libjson-rpc-cpp/microhttpd-mhd-result.patch
@@ -0,0 +1,79 @@
+From fa163678134aced775651558f91a006791e26ef8 Mon Sep 17 00:00:00 2001
+From: Anton Lazarev <antonok35@gmail.com>
+Date: Thu, 13 Aug 2020 12:35:21 -0400
+Subject: [PATCH] use microhttpd's MHD_Result return type
+
+ Originally retrieved from https://github.com/cinemast/libjson-rpc-cpp/commit/fa163678134aced775651558f91a006791e26ef8.patch
+ via https://github.com/cinemast/libjson-rpc-cpp/pull/299, included in-tree because
+ it is unmerged
+
+diff --git a/src/jsonrpccpp/server/connectors/httpserver.cpp b/src/jsonrpccpp/server/connectors/httpserver.cpp
+index a8496154..bd4a81d3 100644
+--- a/src/jsonrpccpp/server/connectors/httpserver.cpp
++++ b/src/jsonrpccpp/server/connectors/httpserver.cpp
+@@ -151,10 +151,10 @@ void HttpServer::SetUrlHandler(const string &url,
+   this->SetHandler(NULL);
+ }
+ 
+-int HttpServer::callback(void *cls, MHD_Connection *connection, const char *url,
+-                         const char *method, const char *version,
+-                         const char *upload_data, size_t *upload_data_size,
+-                         void **con_cls) {
++MHD_Result HttpServer::callback(void *cls, MHD_Connection *connection,
++                                const char *url, const char *method,
++                                const char *version, const char *upload_data,
++                                size_t *upload_data_size, void **con_cls) {
+   (void)version;
+   if (*con_cls == NULL) {
+     struct mhd_coninfo *client_connection = new mhd_coninfo;
+diff --git a/src/jsonrpccpp/server/connectors/httpserver.h b/src/jsonrpccpp/server/connectors/httpserver.h
+index ebd70c9b..e5b57898 100644
+--- a/src/jsonrpccpp/server/connectors/httpserver.h
++++ b/src/jsonrpccpp/server/connectors/httpserver.h
+@@ -79,7 +79,7 @@ class HttpServer : public AbstractServerConnector {
+   std::map<std::string, IClientConnectionHandler *> urlhandler;
+   struct sockaddr_in loopback_addr;
+ 
+-  static int callback(void *cls, struct MHD_Connection *connection,
++  static MHD_Result callback(void *cls, struct MHD_Connection *connection,
+                       const char *url, const char *method, const char *version,
+                       const char *upload_data, size_t *upload_data_size,
+                       void **con_cls);
+diff --git a/src/test/testhttpserver.cpp b/src/test/testhttpserver.cpp
+index 6e6db4b6..15a2ba8b 100644
+--- a/src/test/testhttpserver.cpp
++++ b/src/test/testhttpserver.cpp
+@@ -41,7 +41,7 @@ std::string TestHttpServer::GetHeader(const std::string &key) {
+   return "";
+ }
+ 
+-int TestHttpServer::callback(void *cls, MHD_Connection *connection,
++MHD_Result TestHttpServer::callback(void *cls, MHD_Connection *connection,
+                              const char *url, const char *method,
+                              const char *version, const char *upload_data,
+                              size_t *upload_data_size, void **con_cls) {
+@@ -69,7 +69,7 @@ int TestHttpServer::callback(void *cls, MHD_Connection *connection,
+   return MHD_YES;
+ }
+ 
+-int TestHttpServer::header_iterator(void *cls, MHD_ValueKind kind,
++MHD_Result TestHttpServer::header_iterator(void *cls, MHD_ValueKind kind,
+                                     const char *key, const char *value) {
+   (void)kind;
+   TestHttpServer *_this = static_cast<TestHttpServer *>(cls);
+diff --git a/src/test/testhttpserver.h b/src/test/testhttpserver.h
+index f438c640..71573d6a 100644
+--- a/src/test/testhttpserver.h
++++ b/src/test/testhttpserver.h
+@@ -36,9 +36,9 @@ namespace jsonrpc {
+             std::map<std::string,std::string> headers;
+             std::string response;
+ 
+-            static int callback(void *cls, struct MHD_Connection *connection, const char *url, const char *method, const char *version, const char *upload_data, size_t *upload_data_size, void **con_cls);
++            static MHD_Result callback(void *cls, struct MHD_Connection *connection, const char *url, const char *method, const char *version, const char *upload_data, size_t *upload_data_size, void **con_cls);
+ 
+-            static int header_iterator (void *cls, enum MHD_ValueKind kind, const char *key, const char *value);
++            static MHD_Result header_iterator (void *cls, enum MHD_ValueKind kind, const char *key, const char *value);
+     };
+ 
+ } // namespace jsonrpc
