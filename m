From: "tilcreator" <tilcreator@tc-j.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libspeedhack: init at 0.1
Date: Mon, 21 Nov 2022 17:02:14 +0000
Message-ID: <202212.patch.c69735301a52@nixpkgs.nixlore.dev>
In-Reply-To: <202212@nixpkgs.nixlore.dev>
References: <202212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202212/commits/c69735301a52ddb5f7bce76c1f813d7883fd747c
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/libspeedhack/default.nix     | 38 +++++++++++++++
 pkgs/tools/misc/libspeedhack/fix_paths.patch | 51 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 3 files changed, 91 insertions(+)
 create mode 100644 pkgs/tools/misc/libspeedhack/default.nix
 create mode 100644 pkgs/tools/misc/libspeedhack/fix_paths.patch

diff --git a/pkgs/tools/misc/libspeedhack/default.nix b/pkgs/tools/misc/libspeedhack/default.nix
new file mode 100644
index 000000000000..3c0b6fdc8f6c
--- /dev/null
+++ b/pkgs/tools/misc/libspeedhack/default.nix
@@ -0,0 +1,38 @@
+{ lib, multiStdenv, fetchFromGitHub }:
+
+multiStdenv.mkDerivation rec {
+  pname = "libspeedhack";
+  version = "0.1-x86-multilib";
+
+  src = fetchFromGitHub {
+    owner = "evg-zhabotinsky";
+    repo = pname;
+    rev = version;
+    hash = "sha256-+ymV3hWeNtnaUBPkbELhloQ1UVf1vAwXnPOMj2aun54=";
+  };
+
+  patches = [
+    ./fix_paths.patch
+  ];
+
+  buildPhase = ''
+    make multilib
+  '';
+
+  installPhase = ''
+    ls -la
+    mkdir -p $out/lib/64 $out/lib/32 $out/bin
+    cp lib64/* $out/lib/64
+    cp lib32/* $out/lib/32
+    substituteInPlace speedhack --replace %OUT% $out
+    cp speedhack $out/bin
+  '';
+
+  meta = with lib; {
+    description = " A simple dynamic library to slowdown or speedup games on Linux Resources";
+    homepage = "https://github.com/evg-zhabotinsky/libspeedhack";
+    license = licenses.mit;
+    maintainers = with maintainers; [ tilcreator ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/tools/misc/libspeedhack/fix_paths.patch b/pkgs/tools/misc/libspeedhack/fix_paths.patch
new file mode 100644
index 000000000000..fd65a27c6664
--- /dev/null
+++ b/pkgs/tools/misc/libspeedhack/fix_paths.patch
@@ -0,0 +1,51 @@
+diff --git a/libspeedhack.cpp b/libspeedhack.cpp
+index 4663f61..657a0ba 100644
+--- a/libspeedhack.cpp
++++ b/libspeedhack.cpp
+@@ -10,6 +10,8 @@
+ #include <fcntl.h>
+ #include <clocale>
+ #include <cstring>
++#include <string>
++#include <sstream>
+ #include <mutex>
+ 
+ using namespace std;
+@@ -330,8 +332,12 @@ static void init_libspeedhack()
+ 	the_mutex = new mutex;
+ 	gettimeofday_orig = decltype(gettimeofday_orig)(dlsym(RTLD_NEXT,"gettimeofday"));
+ 	clock_gettime_orig = decltype(clock_gettime_orig)(dlsym(RTLD_NEXT,"clock_gettime"));
+-	efile = fopen("/tmp/speedhack_log", "a");
+-	fd = open("/tmp/speedhack_pipe", O_RDONLY | O_NONBLOCK);
++    std::stringstream log_path;
++	log_path << getenv("XDG_RUNTIME_DIR") << "/speedhack_log";
++	efile = fopen(log_path.str().c_str(), "a");
++    std::stringstream pipe_path;
++	pipe_path << getenv("XDG_RUNTIME_DIR") << "/speedhack_pipe";
++	fd = open(pipe_path.str().c_str(), O_RDONLY | O_NONBLOCK);
+ 	fix_timescale();
+ }
+ 
+diff --git a/speedhack b/speedhack
+index 172c7c3..596a1cc 100755
+--- a/speedhack
++++ b/speedhack
+@@ -1,13 +1,14 @@
+ #!/bin/bash
+ 
+ # Remove old pipe and log
+-rm -f /tmp/speedhack_{pipe,log}
++rm -f $XDG_RUNTIME_DIR/speedhack_{pipe,log}
+ # Create pipe for speed control commands
+-mkfifo /tmp/speedhack_pipe
++mkfifo $XDG_RUNTIME_DIR/speedhack_pipe
++
++echo control pipe and log available at $XDG_RUNTIME_DIR/speedhack_pipe and $XDG_RUNTIME_DIR/speedhack_log
+ 
+-_libdir=$(cd $(dirname "$0"); echo $PWD)  # Directory where this script resides
+ # Fix line below if you put libs in different location
+-LD_LIBRARY_PATH="${_libdir}/lib:${_libdir}/lib64:${_libdir}/lib32${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}" \
++LD_LIBRARY_PATH="%OUT%/lib/64:%OUT%/lib/32${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}" \
+ LD_PRELOAD="libspeedhack.so${LD_PRELOAD:+:$LD_PRELOAD}" \
+ exec "$@"
+ 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d6efe341c6c8..3fc2a1b0e131 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9031,6 +9031,8 @@ with pkgs;
 
   librest_1_0 = callPackage ../development/libraries/librest/1.0.nix { };
 
+  libspeedhack = callPackage ../tools/misc/libspeedhack { };
+
   libwebsockets = callPackage ../development/libraries/libwebsockets { };
 
   libyafaray = callPackage ../tools/graphics/libyafaray { };
