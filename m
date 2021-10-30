From: "Break Yang" <breakds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Package.panda3d: init at 1.10.10
Date: Sat, 30 Oct 2021 18:06:42 +0000
Message-ID: <143874.patch.5038caf78a1a@nixpkgs.nixlore.dev>
In-Reply-To: <143874@nixpkgs.nixlore.dev>
References: <143874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143874/commits/5038caf78a1a4ec8697330ef455be01c48c068d9
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/panda3d/binary-hashes.nix  | 19 ++++++
 .../python-modules/panda3d/default.nix        | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/python-modules/panda3d/binary-hashes.nix
 create mode 100644 pkgs/development/python-modules/panda3d/default.nix

diff --git a/pkgs/development/python-modules/panda3d/binary-hashes.nix b/pkgs/development/python-modules/panda3d/binary-hashes.nix
new file mode 100644
index 000000000000..19ff8e7b362a
--- /dev/null
+++ b/pkgs/development/python-modules/panda3d/binary-hashes.nix
@@ -0,0 +1,19 @@
+version : builtins.getAttr version {
+  "1.10.10" = {
+    x86_64-linux-37 = {
+      name = "panda3d-1.10.10-cp37-cp37m-manylinux1_x86_64.whl";
+      url = https://files.pythonhosted.org/packages/06/39/2b26af1140e46f95f745378ab92bd15ea8c496ef28556b6f7b6caba34f76/panda3d-1.10.10-cp37-cp37m-manylinux1_x86_64.whl;
+      sha256 = "1g7j5c1868y3nm8062w2968hjhy5pdkm6p3lpd06ji56w8795k5c";
+    };
+    x86_64-linux-38 = {
+      name = "panda3d-1.10.10-cp38-cp38-manylinux1_x86_64.whl";
+      url = https://files.pythonhosted.org/packages/64/5d/6bc0cad9778637833caf66493f682f8f42e3ed011f8b8352f40a59520b69/panda3d-1.10.10-cp38-cp38-manylinux1_x86_64.whl;
+      sha256 = "0krhb3jmyv5l0rf77dwy22327p5r0zxjpqi0aagz17kznh1386zs";
+    };
+    x86_64-linux-39 = {
+      name = "panda3d-1.10.10-cp39-cp39-manylinux1_x86_64.whl";
+      url = https://files.pythonhosted.org/packages/3f/20/87b34580f6bfc414cd8b7b874a18e32da939ed102e48cf6e33c170edcd2c/panda3d-1.10.10-cp39-cp39-manylinux1_x86_64.whl;
+      sha256 = "0w5q1yddb300r9vij3k9mmxr874vjfmz9ca0b2mrk5sgjh14a8mq";
+    };
+  };
+}
diff --git a/pkgs/development/python-modules/panda3d/default.nix b/pkgs/development/python-modules/panda3d/default.nix
new file mode 100644
index 000000000000..6e324e72932a
--- /dev/null
+++ b/pkgs/development/python-modules/panda3d/default.nix
@@ -0,0 +1,65 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchurl
+, python
+, isPy37
+, isPy38
+, isPy39
+, autoPatchelfHook
+, libXext
+, libGL
+, gdk-pixbuf
+, cairo
+, pango }:
+
+let pyVerNoDot = builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion;
+    version = "1.10.10";
+    srcs = import ./binary-hashes.nix version;
+    unsupported = throw "Unsupported system";
+in buildPythonPackage rec {
+  pname = "panda3d";
+
+  inherit version;
+
+  format = "wheel";
+
+  src = fetchurl srcs."${stdenv.system}-${pyVerNoDot}" or unsupported;
+
+  disabled = !(isPy37 || isPy38 || isPy39);
+
+  # NOTE(breakds): Panda3d comes with a set of binary tools. There is one tool
+  # called `pstats` that I cannot find proper libraries to patchelf it. Since it
+  # does not affect using panda3d as a library, remove it before applying
+  # patchelf.
+  postInstall = ''
+   rm $out/lib/python${python.pythonVersion}/site-packages/panda3d_tools/pstats
+  '';
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+    libXext
+    libGL
+    gdk-pixbuf
+    cairo
+    pango
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  pythonImportsCheck = [ "panda3d" "panda3d.core" ];
+
+  meta = with lib; {
+    homepage = "https://www.panda3d.org";
+    description = ''
+      Powerful, mature open-source cross-platform game engine for
+      Python and C++, developed by Disney and CMU
+    '';
+    changelog = "https://github.com/panda3d/panda3d/releases/tag/v${version}";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ breakds ];
+    platforms = with platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e97591db0685..d5d4e1dcd893 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5374,6 +5374,8 @@ in {
 
   pamqp = callPackage ../development/python-modules/pamqp { };
 
+  panda3d = callPackage ../development/python-modules/panda3d { };
+
   pandas = callPackage ../development/python-modules/pandas { };
 
   pandas-datareader = callPackage ../development/python-modules/pandas-datareader { };
