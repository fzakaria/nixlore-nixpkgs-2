From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wren: init at 0.4.0
Date: Thu, 01 Sep 2022 15:33:20 +0000
Message-ID: <189295.patch.da178e82ac0e@nixpkgs.nixlore.dev>
In-Reply-To: <189295@nixpkgs.nixlore.dev>
References: <189295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189295/commits/da178e82ac0ecd3073b8d5e4a40f4ea90c9ea2b2
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/wren/cli.nix     | 53 +++++++++++++++++++++
 pkgs/development/compilers/wren/default.nix | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 3 files changed, 103 insertions(+)
 create mode 100644 pkgs/development/compilers/wren/cli.nix
 create mode 100644 pkgs/development/compilers/wren/default.nix

diff --git a/pkgs/development/compilers/wren/cli.nix b/pkgs/development/compilers/wren/cli.nix
new file mode 100644
index 000000000000..a04dd67fc2ef
--- /dev/null
+++ b/pkgs/development/compilers/wren/cli.nix
@@ -0,0 +1,53 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, python3
+}:
+stdenv.mkDerivation rec {
+  pname = "wren-cli";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "wren-lang";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-AUb17rV07r00SpcXAOb9PY8Ea2nxtgdZzHZdzfX5pOA=";
+  };
+
+  patches = [
+    # otherwise fails to build
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/wren-lang/wren-cli/pull/136.patch";
+      sha256 = "sha256-/c1vbc769U/WeLGZiEdnALaooOHQcpTybfbxz+KQYUM=";
+    })
+  ];
+
+  buildInputs = [ python3 ];
+
+  buildPhase = ''
+    make --directory projects/make
+  '';
+
+  doCheck = true;
+
+  # NOTE: there is one test that depends on the realpath of $HOME.
+  checkPhase = ''
+    export HOME=$(mktemp -d)
+    echo "======== Testing Wren CLI ========"
+
+    python3 util/test.py
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mv bin/wren_cli $out/bin/wren
+  '';
+
+  meta = with lib; {
+    description = "A command line tool for the Wren programming language";
+    homepage = "https://github.com/wren-lang/wren-cli";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/development/compilers/wren/default.nix b/pkgs/development/compilers/wren/default.nix
new file mode 100644
index 000000000000..7b2c62cd8c0a
--- /dev/null
+++ b/pkgs/development/compilers/wren/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, python3
+, callPackage
+}:
+let
+  cli =
+    callPackage ./cli.nix { };
+in
+stdenv.mkDerivation rec {
+  pname = "wren";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "wren-lang";
+    repo = pname;
+    rev = version;
+    sha256 = "0w8n5lyn3wa1nmdyci0zi249w1qbq725cr1d9xsg067irq17v8k5";
+  };
+
+  buildPhase = ''
+    make --directory projects/make
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    echo "======== Testing Wren ========"
+    python3 util/test.py
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib
+    cp -r lib $out
+
+    mkdir -p $out/bin
+    cp ${cli}/bin/wren $out/bin/wren
+  '';
+
+  buildInputs = [ python3 ];
+
+  meta = with lib; {
+    description = "A small, fast, class-based concurrent scripting language";
+    homepage = "https://wren.io/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5c39a8405e1..eaab9eba272b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21934,6 +21934,8 @@ with pkgs;
 
   wlr-protocols = callPackage ../development/libraries/wlroots/protocols.nix { };
 
+  wren = callPackage ../development/compilers/wren { };
+
   wt = wt4;
   inherit (callPackages ../development/libraries/wt {
     boost = boost175;
