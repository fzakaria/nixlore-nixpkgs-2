From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bladebit: init at 1.2.4
Date: Tue, 27 Sep 2022 15:47:07 +0000
Message-ID: <193203.patch.5a04dae93435@nixpkgs.nixlore.dev>
In-Reply-To: <193203@nixpkgs.nixlore.dev>
References: <193203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193203/commits/5a04dae934355a420f2c519e2f85b1d080beb7b7
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/bladebit/default.nix          | 50 +++++++++++++++++++
 .../bladebit/dont_fetch_dependencies.patch    | 14 ++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 66 insertions(+)
 create mode 100644 pkgs/applications/blockchains/bladebit/default.nix
 create mode 100644 pkgs/applications/blockchains/bladebit/dont_fetch_dependencies.patch

diff --git a/pkgs/applications/blockchains/bladebit/default.nix b/pkgs/applications/blockchains/bladebit/default.nix
new file mode 100644
index 000000000000..0add59b22f3a
--- /dev/null
+++ b/pkgs/applications/blockchains/bladebit/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, stdenv
+, applyPatches
+, fetchFromGitHub
+, gmp
+, numactl
+, cmake
+, substituteAll
+, python3Packages
+}:
+
+stdenv.mkDerivation rec {
+  pname = "bladebit";
+  version = "1.2.4";
+
+  src = fetchFromGitHub {
+    owner = "Chia-Network";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-K1VlGI6xW+68jlO7rJmguRzivdDtj04/INr6KbopNKI=";
+  };
+
+  patches = [
+    # prevent CMake from trying to get libraries on the Internet
+    (substituteAll {
+      src = ./dont_fetch_dependencies.patch;
+      blspy_src = applyPatches { inherit (python3Packages.blspy) src patches; };
+    })
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ numactl gmp ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -m 755 bladebit $out/bin/bladebit
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/Chia-Network/bladebit";
+    description = "Fast Chia (XCH) RAM-only k32-only Plotter";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ lourkeur ];
+  };
+}
diff --git a/pkgs/applications/blockchains/bladebit/dont_fetch_dependencies.patch b/pkgs/applications/blockchains/bladebit/dont_fetch_dependencies.patch
new file mode 100644
index 000000000000..5f93f84092f9
--- /dev/null
+++ b/pkgs/applications/blockchains/bladebit/dont_fetch_dependencies.patch
@@ -0,0 +1,14 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 517c440..3131f3a 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -37,8 +37,7 @@ include(FetchContent)
+ 
+ FetchContent_Declare(
+   bls
+-  GIT_REPOSITORY https://github.com/Chia-Network/bls-signatures.git
+-  GIT_TAG        1.0.6
++  SOURCE_DIR @blspy_src@
+ )
+ 
+ set(BUILD_BLS_PYTHON_BINDINGS "0" CACHE STRING "0")
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d1d7a0cabe6..17c269242fb2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32827,6 +32827,8 @@ with pkgs;
     inherit (darwin) autoSignDarwinBinariesHook;
   };
 
+  bladebit = callPackage ../applications/blockchains/bladebit { };
+
   cgminer = callPackage ../applications/blockchains/cgminer { };
 
   chia = callPackage ../applications/blockchains/chia { };
