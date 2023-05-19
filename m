From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cppfront: init at unstable-2023-05-15
Date: Fri, 19 May 2023 02:45:45 +0000
Message-ID: <232736.patch.9d980321f0e0@nixpkgs.nixlore.dev>
In-Reply-To: <232736@nixpkgs.nixlore.dev>
References: <232736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232736/commits/9d980321f0e00864dba0cabacb2455561091d2e8
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/cppfront/default.nix            | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/compilers/cppfront/default.nix

diff --git a/pkgs/development/compilers/cppfront/default.nix b/pkgs/development/compilers/cppfront/default.nix
new file mode 100644
index 000000000000..94e350e0a75a
--- /dev/null
+++ b/pkgs/development/compilers/cppfront/default.nix
@@ -0,0 +1,43 @@
+{ stdenv
+, fetchFromGitHub
+, lib
+}:
+
+stdenv.mkDerivation {
+  pname = "cppfront";
+  version = "unstable-2023-05-15";
+
+  src = fetchFromGitHub {
+    repo = "cppfront";
+    owner = "hsutter";
+    rev = "ebe5ebc11303b11d29d6d40d498372c2bea07abd";
+    sha256 = "sha256-PtRmN2HsDC6byXWR2iFepvEg1KBNeIsYm/LKqlFlZ7Y=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+    $CXX source/cppfront.cpp -std=c++20 -o cppfront
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 cppfront $out/bin/cppfront
+    cp -r include $out/include
+    runHook postInstall
+  '';
+
+  meta =
+    let
+      inherit (lib) platforms licenses maintainers;
+    in
+    {
+      platforms = platforms.all;
+      description = "An experimental compiler from a potential C++ 'syntax 2' (Cpp2) to today's 'syntax 1' (Cpp1)";
+      homepage = "https://github.com/hsutter/cppfront";
+      license = licenses.cc-by-nc-nd-40;
+      maintainers = [
+        maintainers.adisbladis
+      ];
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef40c1232340..88e0d0d589c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14719,6 +14719,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
 
+  cppfront = callPackage ../development/compilers/cppfront { };
+
   inherit (callPackages ../development/compilers/crystal {
     llvmPackages = llvmPackages_13;
     stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
