From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libopencm3: init at unstable-2023-08-16
Date: Fri, 25 Aug 2023 18:08:50 +0000
Message-ID: <251421.patch.35cf77cab1c4@nixpkgs.nixlore.dev>
In-Reply-To: <251421@nixpkgs.nixlore.dev>
References: <251421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251421/commits/35cf77cab1c448f68af20fce68815e2983b0cd5e
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../embedded/libopencm3/default.nix           | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/embedded/libopencm3/default.nix

diff --git a/pkgs/development/embedded/libopencm3/default.nix b/pkgs/development/embedded/libopencm3/default.nix
new file mode 100644
index 0000000000000..d59b3ad29eb6a
--- /dev/null
+++ b/pkgs/development/embedded/libopencm3/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, python3
+, writeText
+, unstableGitUpdater
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libopencm3";
+  version = "unstable-2023-08-16";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "32a169207775d6c53c536d46b78ecf8eca3fdd18";
+    hash = "sha256-8lE63woxooREL0r+AE0/2qozyIA+HFipoDu1dLOLzqA=";
+  };
+
+  nativeBuildInputs = [ python3 ];
+
+  postPatch = ''
+    patchShebangs scripts/
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/include/
+    cp -r include/libopencm3/ include/libopencmsis/ $out/include/
+    install -Dm444 lib/*.a lib/*.ld -t $out/lib/
+    # Install some more files to make it actually useful
+    # FHS violation, I know...
+    install -Dm444 mk/* -t $out/mk/
+    install -Dm444 ld/devices.data ld/linker.ld.S -t $out/ld/
+    install -Dm555 scripts/genlink.py -t $out/scripts/
+    runHook postInstall
+  '';
+
+  setupHook = writeText "setup-hook.sh" ''
+    addOpencm3Dir () {
+      export MAKEFLAGS+=" OPENCM3_DIR=@out@"
+    }
+    addEnvHooks "$hostOffset" addOpencm3Dir
+  '';
+
+  passthru.updateScript = unstableGitUpdater { url = src.gitRepoUrl; };
+
+  meta = with lib; {
+    description = "Open-source lowlevel hardware library for various ARM Cortex-M microcontrollers";
+    longDescription = ''
+      Libopencm3 packaged for easy integration with Nixpkgs. A nix-shell can be launched with:
+
+        nix-shell -E '(import <nixpkgs> { }).pkgsCross.arm-embedded.callPackage ({ mkShell, libopencm3 }: mkShell { buildInputs = [ libopencm3 ]; }) { }'
+
+      If you prefer using it as source code, use ${pname}.src instead.
+    '';
+    homepage = "https://libopencm3.org/";
+    license = licenses.lgpl3;
+    platforms = [ "arm-none" ];
+    maintainers = with maintainers; [ chuangzhu ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 46c281874e0b0..c2fab6773cafa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23356,6 +23356,8 @@ with pkgs;
 
   libopenaptx = callPackage ../development/libraries/libopenaptx { };
 
+  libopencm3 = callPackage ../development/embedded/libopencm3 { };
+
   libopenglrecorder = callPackage ../development/libraries/libopenglrecorder { };
 
   libopus = callPackage ../development/libraries/libopus { };
