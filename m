From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] WIP: python wasmer-compiler
Date: Sat, 19 Jun 2021 06:01:48 +0000
Message-ID: <127440.patch.9140b81b0fae@nixpkgs.nixlore.dev>
In-Reply-To: <127440@nixpkgs.nixlore.dev>
References: <127440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127440/commits/9140b81b0fae8ebe248d1165ba4ee4349aa18e57
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wasmer-compiler-cranelift/default.nix     | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/wasmer-compiler-cranelift/default.nix

diff --git a/pkgs/development/python-modules/wasmer-compiler-cranelift/default.nix b/pkgs/development/python-modules/wasmer-compiler-cranelift/default.nix
new file mode 100644
index 000000000000..767071604cd0
--- /dev/null
+++ b/pkgs/development/python-modules/wasmer-compiler-cranelift/default.nix
@@ -0,0 +1,61 @@
+{ lib, buildPythonPackage, fetchFromGitHub, rustPlatform
+, python
+, llvm_11
+, libffi
+, zlib
+, ncurses
+, libxml2
+, pkg-config
+}:
+
+let
+  pname = "wasmer-compiler-cranelift";
+  # setup.py for wasmer-compiler-cranelift wasn't added until after tag
+  version = "unstable-2021-05-12";
+
+  src = fetchFromGitHub {
+    owner = "wasmerio";
+    repo = "wasmer-python";
+    rev = "c2ef240e0355b7ab3b5f3cf5ae0954cda79304a5";
+    sha256 = "1yq45ggpqjq23pvf3fz3g7wr2maw8ls2mr2x7aq6rrrdp4029ps2";
+  };
+
+  meta = with lib; {
+    description = "Cranelift compiler for the `wasmer` package";
+    homepage = "https://github.com/wasmerio/wasmer-python";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jonringer ];
+  };
+
+  nativeExtensions = rustPlatform.buildRustPackage rec {
+    inherit pname version src meta;
+
+    cargoSha256 = "0538zqjg8c1ahahjn92sqnsxixa6hi5sj1rrvw864yxiidddzxpd";
+
+    nativeBuildInputs = [ python pkg-config llvm_11 ];
+
+    buildInputs = [ zlib ncurses libffi libxml2 python ];
+
+    NIX_LDFLAGS = "-lpython3 ";
+
+    # tests are unable to link to python
+    doCheck = false;
+  };
+
+in buildPythonPackage rec {
+  inherit pname version src meta;
+
+  preConfigure = ''
+    cd packages/any-compiler-cranelift/
+  '';
+
+  # the setup.py just installs a __init__.py which throws an error, replace with native extensions
+  postInstall = ''
+    ln -fs -t $out/${python.sitePackages} ${nativeExtensions}/lib/*
+  '';
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "libwasmer_compiler_cranelift" ];
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 86ac6b5027fd..4ec47ba027da 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9020,6 +9020,10 @@ in {
 
   wasmer = callPackage ../development/python-modules/wasmer { };
 
+  wasmer-compiler-cranelift = callPackage ../development/python-modules/wasmer-compiler-cranelift {
+    inherit (pkgs) zlib ncurses libffi libxml2 pkg-config;
+  };
+
   watchdog = callPackage ../development/python-modules/watchdog {
     inherit (pkgs.darwin.apple_sdk.frameworks) CoreServices;
   };
