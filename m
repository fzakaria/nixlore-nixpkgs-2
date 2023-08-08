From: "Philipp Middendorf" <philipp.middendorf@desy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] try to build it on darwin
Date: Tue, 08 Aug 2023 12:45:28 +0000
Message-ID: <247936.patch.fe9643613ccd@nixpkgs.nixlore.dev>
In-Reply-To: <247936@nixpkgs.nixlore.dev>
References: <247936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247936/commits/fe9643613ccd4739817e76c5afe937ab0fff8db9
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/system/tango-controls/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/system/tango-controls/default.nix b/pkgs/applications/system/tango-controls/default.nix
index 050e1502477f..579e21c823e5 100644
--- a/pkgs/applications/system/tango-controls/default.nix
+++ b/pkgs/applications/system/tango-controls/default.nix
@@ -55,8 +55,7 @@ stdenv.mkDerivation rec {
     doxygen
     # needed for the docs
     graphviz
-    systemd
-  ];
+  ] ++ lib.optional (!stdenv.isDarwin) systemd;
   propagatedBuildInputs = [ omniorb_4_2 cppzmq zeromq libjpeg_turbo ];
 
   cmakeFlags = [
@@ -69,11 +68,9 @@ stdenv.mkDerivation rec {
     "-DTSD_JAVA_PATH=${openjdk11}"
   ];
 
-  patches = [
-    # To build proper systemd services for Tango, we need a way to tell when the DB service is started.
-    # This patch adds systemd support for this.
-    ./sd_notify_cmake.patch
-  ];
+  # To build proper systemd services for Tango, we need a way to tell when the DB service is started.
+  # This patch adds systemd support for this.
+  patches = lib.optional (!stdenv.isDarwin) ./sd_notify_cmake.patch;
 
   postPatch = ''
     sed -i -e 's#Requires: libzmq#Requires: libzmq cppzmq#' -e 's#libdir=.*#libdir=@CMAKE_INSTALL_FULL_LIBDIR@#' lib/cpp/tango.pc.cmake
