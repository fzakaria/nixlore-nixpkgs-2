From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pycom-fwtool: init at 1.16.5
Date: Sun, 31 Jul 2022 01:01:28 +0000
Message-ID: <184051.patch.772487c0dd1b@nixpkgs.nixlore.dev>
In-Reply-To: <184051@nixpkgs.nixlore.dev>
References: <184051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184051/commits/772487c0dd1b443897d56b587baf2a656423db40
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pycom-fwtool/default.nix | 58 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/tools/admin/pycom-fwtool/default.nix

diff --git a/pkgs/tools/admin/pycom-fwtool/default.nix b/pkgs/tools/admin/pycom-fwtool/default.nix
new file mode 100644
index 000000000000..6cf67de1c6ee
--- /dev/null
+++ b/pkgs/tools/admin/pycom-fwtool/default.nix
@@ -0,0 +1,58 @@
+{ stdenvNoCC, lib, zlib, libxcb, fetchurl, autoPatchelfHook, buildFHSUserEnv }:
+
+let
+  version = "1.16.5";
+
+  # Unwrapped package, for putting into the FHS env
+  pycom-fwtool-unwrapped = stdenvNoCC.mkDerivation {
+    pname = "pycom-fwtool-unwrapped";
+    inherit version;
+
+    src = fetchurl {
+      url = "https://software.pycom.io/downloads/pycom_firmware_update_${version}-amd64.tar.gz";
+      sha256 = "sha256-AsGblyB+9YU37NiA1Dd83Hhp/9nKZNw5VKy3Jv3RPU4=";
+    };
+
+    sourceRoot = "pyupgrade";
+
+    buildInputs = [ zlib ];
+
+    nativeBuildInputs = [ autoPatchelfHook ];
+
+    installPhase = ''
+      mkdir -p $out/bin
+      install -m755 -D pycom-fwtool $out/bin
+      install -m755 -D pycom-fwtool-cli $out/bin
+    '';
+  };
+
+  # FHS env, since the binary looks for libxcb with dlopen(), and sources can't
+  # be patched
+  env = buildFHSUserEnv {
+    name = "pycom-fwtool-env-${version}";
+    targetPkgs = _: [ pycom-fwtool-unwrapped libxcb ];
+    runScript = "pycom-fwtool";
+  };
+
+in stdenvNoCC.mkDerivation {
+  pname = "pycom-fwtool";
+  inherit version;
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    ln -s ${env}/bin/* $out/bin/pycom-fwtool
+    ln -s ${pycom-fwtool-unwrapped}/bin/pycom-fwtool-cli $out/bin/pycom-fwtool-cli
+  '';
+
+  meta = with lib; {
+    homepage = "https://software.pycom.io/";
+    platforms = [ "x86_64-linux" ];
+    description = "A tool for updating your Pycom device with the specified firmware image file";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ matthewcroughan ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab4f7974df76..f73b18e7e23c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9940,6 +9940,8 @@ with pkgs;
 
   pycflow2dot = with python3.pkgs; toPythonApplication pycflow2dot;
 
+  pycom-fwtool = callPackage ../tools/admin/pycom-fwtool { };
+
   pydf = callPackage ../applications/misc/pydf { };
 
   pyinfra = with python3Packages; toPythonApplication pyinfra;
