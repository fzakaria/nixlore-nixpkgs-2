From: "Yongun Seong" <nevivurn@nevi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wasm: remove
Date: Fri, 19 May 2023 20:55:07 +0000
Message-ID: <232892.patch.7c5d339b09a0@nixpkgs.nixlore.dev>
In-Reply-To: <232892@nixpkgs.nixlore.dev>
References: <232892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232892/commits/7c5d339b09a02c25af5333cb9de071faaa946b26
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wasm/default.nix           | 30 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 32 deletions(-)
 delete mode 100644 pkgs/development/python-modules/wasm/default.nix

diff --git a/pkgs/development/python-modules/wasm/default.nix b/pkgs/development/python-modules/wasm/default.nix
deleted file mode 100644
index adc3c958bee1..000000000000
--- a/pkgs/development/python-modules/wasm/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ buildPythonPackage
-, fetchPypi
-, pythonAtLeast
-, lib
-}:
-
-buildPythonPackage rec {
-  pname = "wasm";
-  version = "1.2";
-
-  disabled = pythonAtLeast "3.10"; # project is abandoned, remove we whe move to py310/311
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "179xcinfc35xgk0bf9y58kwxzymzk7c1p58w6khmqfiqvb91j3r8";
-  };
-
-  # there are no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "wasm" ];
-
-  meta = with lib; {
-    description = "WebAssembly decoder and disassembler";
-    homepage = "https://github.com/athre0z/wasm";
-    changelog = "https://github.com/athre0z/wasm/blob/master/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ arturcygan ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 08f14364af15..d1e377abe03e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -306,6 +306,7 @@ mapAliases ({
   uproot3-methods = throw "uproot3-methods has been removed"; # added 2022-12-13
   virtual-display = throw "virtual-display has been renamed to PyVirtualDisplay"; # added 2023-01-07
   Wand = wand; # added 2022-11-13
+  wasm = throw "wasm has been removed because it no longer builds and is unmaintained"; # added 2023-05-20
   WazeRouteCalculator = wazeroutecalculator; # added 2021-09-29
   weakrefmethod = throw "weakrefmethod was removed since it's not needed in Python >= 3.4"; # added 2022-12-01
   webapp2 = throw "webapp2 is unmaintained since 2012"; # added 2022-05-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 787daef23160..6402f35bd98a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12786,8 +12786,6 @@ self: super: with self; {
 
   wasserstein = callPackage ../development/python-modules/wasserstein { };
 
-  wasm = callPackage ../development/python-modules/wasm { };
-
   wasmerPackages = pkgs.recurseIntoAttrs (callPackage ../development/python-modules/wasmer { });
   inherit (self.wasmerPackages) wasmer wasmer-compiler-cranelift wasmer-compiler-llvm wasmer-compiler-singlepass;
 
