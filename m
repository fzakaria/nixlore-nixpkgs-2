From: "Someone" <newkozlukov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] python3Packages.openai-triton: inline bash comments
Date: Wed, 05 Apr 2023 23:07:41 +0000
Message-ID: <224898.patch.b5d94f4799ac@nixpkgs.nixlore.dev>
In-Reply-To: <224898@nixpkgs.nixlore.dev>
References: <224898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224898/commits/b5d94f4799acdb5882ba95da841f500b386598c1
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The drawback of this is that the comments now affect outPath's. Hopefully, though, we'll remove this preFixup soon anyway

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../python-modules/openai-triton/default.nix  | 37 ++++++++-----------
 1 file changed, 16 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
index 4510165bf2ae..80def7898627 100644
--- a/pkgs/development/python-modules/openai-triton/default.nix
+++ b/pkgs/development/python-modules/openai-triton/default.nix
@@ -163,31 +163,26 @@ buildPythonPackage {
   ];
 
   # Avoid GLIBCXX mismatch with other cuda-enabled python packages
-  preConfigure =
-    ''
-      export CC="${backendStdenv.cc}/bin/cc";
-      export CXX="${backendStdenv.cc}/bin/c++";
-    ''
+  preConfigure = ''
+    export CC="${backendStdenv.cc}/bin/cc";
+    export CXX="${backendStdenv.cc}/bin/c++";
+
     # Upstream's setup.py tries to write cache somewhere in ~/
-    + ''
-      export HOME=$TMPDIR
-    ''
+    export HOME=$TMPDIR
+
     # Upstream's github actions patch setup.cfg to write base-dir. May be redundant
-    + ''
-      echo "" >> python/setup.cfg
-      echo "[build_ext]" >> python/setup.cfg
-      echo "base-dir=$PWD" >> python/setup.cfg
-    ''
+    echo "
+    [build_ext]
+    base-dir=$PWD" >> python/setup.cfg
+
     # The rest (including buildPhase) is relative to ./python/
-    + ''
-      cd python/
-    ''
+    cd python/
+
     # Work around download_and_copy_ptxas()
-    + ''
-      dst_cuda="$PWD/triton/third_party/cuda/bin"
-      mkdir -p "$dst_cuda"
-      ln -s "${ptxas}" "$dst_cuda/"
-    '';
+    dst_cuda="$PWD/triton/third_party/cuda/bin"
+    mkdir -p "$dst_cuda"
+    ln -s "${ptxas}" "$dst_cuda/"
+  '';
 
   # CMake is run by setup.py instead
   dontUseCmakeConfigure = true;
