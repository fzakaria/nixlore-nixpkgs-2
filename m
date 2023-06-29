From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gem5: init at v22.1
Date: Thu, 29 Jun 2023 00:29:27 +0000
Message-ID: <240446.patch.4dce40f928f7@nixpkgs.nixlore.dev>
In-Reply-To: <240446@nixpkgs.nixlore.dev>
References: <240446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240446/commits/4dce40f928f7e6faab6d191101552ab76a3109a5
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
Change-Id: Ivuppvruyvzmvmpmywsvnxnluvwpoylrv
---
 pkgs/tools/virtualization/gem5/default.nix | 78 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/tools/virtualization/gem5/default.nix

diff --git a/pkgs/tools/virtualization/gem5/default.nix b/pkgs/tools/virtualization/gem5/default.nix
new file mode 100644
index 000000000000..471678fa916d
--- /dev/null
+++ b/pkgs/tools/virtualization/gem5/default.nix
@@ -0,0 +1,78 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+
+, scons
+, m4
+, protobuf
+, pkg-config
+, makeWrapper
+
+, zlib
+, gperftools
+, libpng
+, python3Packages
+}:
+
+let
+  pypkgs = with python3Packages; [
+    pybind11
+    pyparsing
+    pydot
+  ];
+
+  pypath = lib.makeSearchPathOutput "lib" python3Packages.python.sitePackages pypkgs;
+in
+stdenv.mkDerivation rec {
+  pname = "gem5";
+  version = "22.1.0.0";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-Yxag8emR6hf7oX4GAtQi/YYcKrpXicUoQg5+rjKyjc0=";
+  };
+
+  enableParallelBuilding = true;
+  buildFlags = [ "build/ALL/gem5.opt" ];
+
+  nativeBuildInputs = [ makeWrapper python3Packages.python scons pkg-config protobuf m4 ];
+  buildInputs = [ zlib gperftools libpng ] ++ pypkgs;
+
+  postPatch = ''
+    patchShebangs .
+
+    substituteInPlace src/base/date.cc \
+      --replace '__DATE__' "\"$(date -ud "@$SOURCE_DATE_EPOCH" +'%b %d %Y')\"" \
+      --replace '__TIME__' "\"$(date -ud "@$SOURCE_DATE_EPOCH" +'%T')\""
+
+    rm -rf ext/pybind11
+    substituteInPlace ext/sst/Makefile \
+      --replace "-I../../ext/pybind11/include/" ' ''${shell pybind11-config --includes}'
+    substituteInPlace SConstruct \
+      --replace "env.Prepend(CPPPATH=Dir('ext/pybind11/include/'))" ""
+  '';
+
+  installPhase = ''
+    mkdir -p $out/share/gem5
+    mv configs $out/share/gem5/configs
+
+    mkdir -p $out/bin
+    cp build/ALL/gem5.opt $out/bin/gem5.opt
+    cp build/ALL/gem5py $out/bin/gem5py
+    cp build/ALL/gem5py_m5 $out/bin/gem5py_m5
+
+    for i in $out/bin/*; do
+      wrapProgram $i --prefix PYTHONPATH : ${pypath}
+    done
+  '';
+
+  meta = {
+    description = "A modular full-system simulator for platform and computer-architecture research";
+    homepage = "https://gem5.org";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ thoughtpolice ];
+    platforms = with lib.platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 45c9ba6b080b..89f31d3c7cb3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3189,6 +3189,8 @@ with pkgs;
 
   exoscale-cli = callPackage ../tools/admin/exoscale-cli { };
 
+  gem5 = callPackage ../tools/virtualization/gem5 { };
+
   altermime = callPackage ../tools/networking/altermime { };
 
   alttab = callPackage ../tools/X11/alttab { };
