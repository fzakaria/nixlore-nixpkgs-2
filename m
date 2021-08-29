From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] root.tests.roottest: init
Date: Sun, 29 Aug 2021 09:14:44 +0000
Message-ID: <136088.patch.64a9cbee5776@nixpkgs.nixlore.dev>
In-Reply-To: <136088@nixpkgs.nixlore.dev>
References: <136088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136088/commits/64a9cbee5776dd71bbbd9edbbe810a9e5da0b0bf
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/root/default.nix             |  4 ++
 .../science/misc/root/roottest.nix            | 51 +++++++++++++++++++
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/applications/science/misc/root/roottest.nix

diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
index 8aa9006d5232..25f719220d86 100644
--- a/pkgs/applications/science/misc/root/default.nix
+++ b/pkgs/applications/science/misc/root/default.nix
@@ -1,5 +1,6 @@
 { stdenv
 , lib
+, callPackage
 , fetchurl
 , makeWrapper
 , cmake
@@ -155,6 +156,9 @@ stdenv.mkDerivation rec {
 
   setupHook = ./setup-hook.sh;
 
+  passthru = { inherit python; };
+  passthru.tests.roottest = callPackage ./roottest.nix { };
+
   meta = with lib; {
     homepage = "https://root.cern.ch/";
     description = "A data analysis framework";
diff --git a/pkgs/applications/science/misc/root/roottest.nix b/pkgs/applications/science/misc/root/roottest.nix
new file mode 100644
index 000000000000..451ddb085912
--- /dev/null
+++ b/pkgs/applications/science/misc/root/roottest.nix
@@ -0,0 +1,51 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, gtest
+, lz4
+, root
+, zstd
+}:
+
+stdenv.mkDerivation rec {
+  pname = "roottest";
+  inherit (root) version;
+
+  src = fetchFromGitHub {
+    owner = "root-project";
+    repo = "roottest";
+    rev = "v" + builtins.replaceStrings [ "." ] [ "-" ] version;
+    hash = "sha256-qiHoE1y8lCqRWSxuphViFT+RepZnMjK/8bk9jZJSPZk=";
+  };
+
+  dontInstall = true;
+
+  postPatch = ''
+    substituteInPlace cmake/modules/SearchInstalledSoftwareRoottest.cmake \
+      --replace 'if(NOT TARGET gtest)' 'if(FALSE)'
+    substituteInPlace python/CMakeLists.txt \
+      --replace "find_python_module(pytest REQUIRED)" "" \
+      --replace "if (PY_PYTEST_FOUND)" "if (TRUE)"
+  '';
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ gtest lz4 root root.python root.python.pkgs.pytest zstd ];
+
+  cmakeFlags = lib.optionals stdenv.isDarwin [
+    "-DCMAKE_SKIP_BUILD_RPATH=OFF" # https://github.com/NixOS/nixpkgs/pull/108496
+    "-DCMAKE_DISABLE_FIND_PACKAGE_Python2=TRUE"
+  ];
+
+  postBuild = ''
+    touch "$out"
+  '';
+
+  meta = with lib; {
+    homepage = "https://root.cern.ch/";
+    description = "The ROOT test suite";
+    platforms = platforms.unix;
+    maintainers = [ maintainers.veprbl ];
+    license = licenses.lgpl21;
+  };
+}
