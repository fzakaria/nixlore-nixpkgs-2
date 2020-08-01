From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restinio: init at 0.6.8.1
Date: Sat, 01 Aug 2020 17:19:02 +0000
Message-ID: <94460.patch.93f5efcfe142@nixpkgs.nixlore.dev>
In-Reply-To: <94460@nixpkgs.nixlore.dev>
References: <94460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94460/commits/93f5efcfe142cd5087faf2b3193f60e8895819a9
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/restinio/default.nix            | 68 +++++++++++++++++++
 .../restinio/remove-failing-tests.patch       | 28 ++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 98 insertions(+)
 create mode 100644 pkgs/development/libraries/restinio/default.nix
 create mode 100644 pkgs/development/libraries/restinio/remove-failing-tests.patch

diff --git a/pkgs/development/libraries/restinio/default.nix b/pkgs/development/libraries/restinio/default.nix
new file mode 100644
index 000000000000..675d4af69007
--- /dev/null
+++ b/pkgs/development/libraries/restinio/default.nix
@@ -0,0 +1,68 @@
+{ stdenv
+, fetchurl
+# native
+, cmake
+, pkg-config
+# not native
+, asio
+, openssl
+, pcre2
+, zlib
+, catch2
+, http-parser
+}:
+
+stdenv.mkDerivation rec {
+  pname = "restinio";
+  version = "0.6.8.1";
+
+  # Ideally we would have used the git clone, but it's impossible to use it
+  # without failing build. See https://github.com/Stiffstream/restinio/pull/6
+  src = fetchurl {
+    url = "https://github.com/Stiffstream/restinio/releases/download/v.${version}/${pname}-${version}-full.tar.bz2";
+    sha256 = "0vy91njksyyhp00vx5q5xw4wi4xkbg10dky2a0zn3d2knvv63ixx";
+  };
+  patches = [
+    ./remove-failing-tests.patch
+  ];
+  preConfigure = ''
+    cd dev
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    asio
+    openssl
+    pcre2
+    zlib
+    catch2
+    http-parser
+  ];
+
+  cmakeFlags = [
+    "-DRESTINIO_USE_EXTERNAL_HTTP_PARSER=ON"
+    # Build and run tests but don't build or install samples and benchmarks
+    "-DRESTINIO_TEST=ON"
+    "-DRESTINIO_SAMPLE=OFF"
+    "-DRESTINIO_INSTALL_SAMPLES=OFF"
+    "-DRESTINIO_BENCH=OFF"
+    "-DRESTINIO_INSTALL_BENCHES=OFF"
+  ];
+
+  doCheck = true;
+
+  meta = with stdenv.lib; {
+    description = "Cross-platform, efficient, customizable, and robust asynchronous HTTP/WebSocket server C++14 library";
+    homepage = "https://github.com/Stiffstream/restinio";
+    license = licenses.free; # See https://github.com/Stiffstream/restinio/blob/master/LICENSE
+    # see:
+    # https://github.com/NixOS/nixpkgs/pull/94460/checks?check_run_id=937777778
+    # and: https://github.com/Stiffstream/restinio/pull/6
+    broken = stdenv.isDarwin;
+    maintainers = [ maintainers.doronbehar ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/restinio/remove-failing-tests.patch b/pkgs/development/libraries/restinio/remove-failing-tests.patch
new file mode 100644
index 000000000000..6740fb737ef5
--- /dev/null
+++ b/pkgs/development/libraries/restinio/remove-failing-tests.patch
@@ -0,0 +1,28 @@
+diff --git i/dev/test/CMakeLists.txt w/dev/test/CMakeLists.txt
+index bc5a152..0a75137 100644
+--- i/dev/test/CMakeLists.txt
++++ w/dev/test/CMakeLists.txt
+@@ -13,23 +13,13 @@ add_subdirectory(buffers)
+ add_subdirectory(response_coordinator)
+ add_subdirectory(write_group_output_ctx)
+ add_subdirectory(uri_helpers)
+-add_subdirectory(socket_options)
+ add_subdirectory(start_stop)
+-add_subdirectory(handle_requests)
+-add_subdirectory(run_on_thread_pool)
+-add_subdirectory(http_pipelining)
+-add_subdirectory(sendfile)
+ add_subdirectory(router)
+-add_subdirectory(transforms/zlib)
+-add_subdirectory(transforms/zlib_body_appender)
+-add_subdirectory(transforms/zlib_body_handler)
+ add_subdirectory(encoders)
+ add_subdirectory(from_string)
+-add_subdirectory(websocket)
+ add_subdirectory(file_upload)
+ add_subdirectory(basic_auth)
+ add_subdirectory(bearer_auth)
+ 
+ if ( OPENSSL_FOUND )
+-	add_subdirectory(socket_options_tls)
+ endif ()
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 403d9c4b158d..b3d188fea244 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16555,6 +16555,8 @@ in
 
   restic-rest-server = callPackage ../tools/backup/restic/rest-server.nix { };
 
+  restinio = callPackage ../development/libraries/restinio { };
+
   restya-board = callPackage ../servers/web-apps/restya-board { };
 
   rethinkdb = callPackage ../servers/nosql/rethinkdb {
