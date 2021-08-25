From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] cbqn: init at unstable-2021-08-24
Date: Wed, 25 Aug 2021 12:08:56 +0000
Message-ID: <135665.patch.90e23bcd6999@nixpkgs.nixlore.dev>
In-Reply-To: <135665@nixpkgs.nixlore.dev>
References: <135665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135665/commits/90e23bcd699938376f54846ba36e833c0475e5ab
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/cbqn/default.nix | 76 +++++++++++++++++++
 .../interpreters/cbqn/generated.patch         | 15 ++++
 pkgs/top-level/all-packages.nix               |  4 +
 3 files changed, 95 insertions(+)
 create mode 100644 pkgs/development/interpreters/cbqn/default.nix
 create mode 100644 pkgs/development/interpreters/cbqn/generated.patch

diff --git a/pkgs/development/interpreters/cbqn/default.nix b/pkgs/development/interpreters/cbqn/default.nix
new file mode 100644
index 000000000000..17df4289bce4
--- /dev/null
+++ b/pkgs/development/interpreters/cbqn/default.nix
@@ -0,0 +1,76 @@
+{ stdenv, lib, fetchFromGitHub, bootstrapped ? true, ripgrep }:
+
+let
+  libBQN = fetchFromGitHub {
+    owner = "mlochbaum";
+    repo = "bqn";
+    rev = "e46d1edb07cea7f9a5be26165213db8a17b4fa4f";
+    sha256 = "13kbak06ivw935jfdc98k8bxy0qkpdj2xwp1ajqbkckbr02pqz40";
+  };
+
+  bytecode = fetchFromGitHub {
+    owner = "dzaima";
+    repo = "cbqn";
+    rev = "6aa6834666e91f2490a86efd249ba9c7b1d35794";
+    sha256 = "046k0gkwc5mw4wm551hsgiqcvmh0a7j43pr55l8sh6faliqgrnhi";
+  };
+
+  src = fetchFromGitHub {
+    owner = "dzaima";
+    repo = "cbqn";
+    rev = "a7ee8044d165119c6df8e93c5c13286bac54bf59";
+    sha256 = "1zqfa8pzqhgg1n7xs46fjqhqh3njsyrk9b8lbzcl6ka4rrjkx4j5";
+  };
+
+  generic = { useBytecode ? false, bqn ? null, fullTestSuite ? true }:
+    # Either use bytecode, or have bqn specified.
+    assert (bqn != null) == !useBytecode;
+
+    stdenv.mkDerivation rec {
+      pname = "cbqn" + lib.optionalString useBytecode "-bytecode";
+      version = "unstable-2021-08-24";
+
+      inherit src;
+      patches = lib.optional useBytecode ./generated.patch;
+      nativeBuildInputs = [ bqn ];
+      checkInputs = lib.optional fullTestSuite ripgrep;
+
+      buildPhase = (if useBytecode then ''
+        echo "Copying bytecode from bootstrap"
+        cp ${bytecode}/src/gen/* src/gen/
+      '' else ''
+        echo "Generating bytecode..."
+        bqn ./genRuntime ${libBQN}
+      '') + ''
+        sed -i 's|/usr/bin/env bash|${stdenv.shell}|' makefile
+        make
+      '';
+
+      installPhase = ''
+        mkdir -p $out/bin
+        cp BQN $out/bin
+        ln -s $out/bin/BQN $out/bin/bqn
+      '';
+
+      doCheck = true;
+      checkPhase = ''
+        # Implement a very rudimentary smoke test
+        echo "↕4" | ./BQN | grep "0 1 2 3"
+      '' + lib.optionalString fullTestSuite ''
+        ./BQN ${libBQN}/test/this.bqn | rg --passthru "All passed!"
+      '';
+
+      meta = with lib; {
+        description = "An APL-like programming language";
+        maintainers = with maintainers; [ synthetica ];
+        platforms = with platforms; all;
+        license = licenses.isc;
+        homepage = "https://mlochbaum.github.io/BQN/";
+      };
+    };
+
+  phase1 = generic { useBytecode = true; fullTestSuite = false; };
+  phase2 = generic { bqn = phase1; };
+  phase3 = generic { bqn = phase2; };
+in
+  if bootstrapped then phase3 else phase1
diff --git a/pkgs/development/interpreters/cbqn/generated.patch b/pkgs/development/interpreters/cbqn/generated.patch
new file mode 100644
index 000000000000..7626a7358e0a
--- /dev/null
+++ b/pkgs/development/interpreters/cbqn/generated.patch
@@ -0,0 +1,15 @@
+diff --git a/makefile b/makefile
+index a5f3d75..f617e25 100644
+--- a/makefile
++++ b/makefile
+@@ -109,9 +109,7 @@ ${bd}/%.o: src/builtins/%.c
+ 
+ 
+ src/gen/customRuntime:
+-	@echo "Copying precompiled bytecode from the bytecode branch"
+-	git checkout remotes/origin/bytecode src/gen/{compiler,formatter,runtime0,runtime1,src}
+-	git reset src/gen/{compiler,formatter,runtime0,runtime1,src}
++	@echo "Generated files handled by Nix"
+ ${bd}/load.o: src/gen/customRuntime
+ 
+ -include $(bd)/*.d
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7d4076043088..22ffcc1523bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1395,6 +1395,10 @@ with pkgs;
 
   catcli = python3Packages.callPackage ../tools/filesystems/catcli { };
 
+  cbqn = callPackage ../development/interpreters/cbqn {
+    stdenv = clangStdenv;
+  };
+
   chezmoi = callPackage ../tools/misc/chezmoi { };
 
   chipsec = callPackage ../tools/security/chipsec {
