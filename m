From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lpython: init at 0.19.0
Date: Tue, 08 Aug 2023 18:59:53 +0000
Message-ID: <247989.patch.166ee6a07a80@nixpkgs.nixlore.dev>
In-Reply-To: <247989@nixpkgs.nixlore.dev>
References: <247989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247989/commits/166ee6a07a80b764b7a66425e87294388de98668
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/lpython/default.nix          | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/interpreters/lpython/default.nix

diff --git a/pkgs/development/interpreters/lpython/default.nix b/pkgs/development/interpreters/lpython/default.nix
new file mode 100644
index 000000000000..4e7164ad79c3
--- /dev/null
+++ b/pkgs/development/interpreters/lpython/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, fetchFromGitHub
+, cmake
+, stdenv
+, bison
+, llvmPackages
+, python3
+, rapidjson
+, re2c
+, zlib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lpython";
+  version = "0.19.0";
+
+  src = fetchFromGitHub {
+    owner = "lcompilers";
+    repo = "lpython";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-mT/RkeDhJg2EP5QzimWDL43xaY57/DBaJeWLpiLvesg=";
+  };
+
+  postPatch = ''
+    substituteInPlace build0.sh --replace "ci/version.sh" "echo ${finalAttrs.version} > version"
+  '';
+
+  cmakeFlags = [
+    "-DLPYTHON_BUILD_ALL=ON"
+    "-DWITH_FMT=ON"
+    "-DWITH_JSON=ON"
+    "-DWITH_LLVM=ON"
+    "-DWITH_LSP=ON"
+  ] ++ lib.optionals (stdenv.isLinux) [ "-DZLIB_LIBRARY=${zlib}/lib/libz.so" ];
+
+  preConfigure = ''
+    sh build0.sh
+  '';
+
+  buildInputs = [
+    zlib
+    rapidjson
+  ];
+
+  nativeBuildInputs = [
+    bison
+    cmake
+    llvmPackages.llvm
+    python3
+    re2c
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "High performance typed Python compiler";
+    homepage = "https://lpython.org";
+    license = lib.licenses.bsd3;
+    mainProgram = "lpython";
+    maintainers = with lib.maintainers; [ dit7ya ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9ead406f346d..573c18604890 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9744,6 +9744,8 @@ with pkgs;
 
   lpcnetfreedv = callPackage ../development/libraries/lpcnetfreedv { };
 
+  lpython = callPackage ../development/interpreters/lpython { };
+
   lsd = callPackage ../tools/misc/lsd { };
 
   lsdvd = callPackage ../tools/cd-dvd/lsdvd { };
