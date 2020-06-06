From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] molot-lite: init at unstable-2014-04-23
Date: Sat, 06 Jun 2020 23:45:36 +0000
Message-ID: <89709.patch.9841a891ef18@nixpkgs.nixlore.dev>
In-Reply-To: <89709@nixpkgs.nixlore.dev>
References: <89709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89709/commits/9841a891ef1835dab14ed1bcf9b283a3450a0768
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/molot-lite/base.nix   | 26 +++++++++++++++++++
 .../applications/audio/molot-lite/default.nix | 14 ++++++++++
 pkgs/applications/audio/molot-lite/mono.nix   | 18 +++++++++++++
 pkgs/applications/audio/molot-lite/stereo.nix | 18 +++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 5 files changed, 80 insertions(+)
 create mode 100644 pkgs/applications/audio/molot-lite/base.nix
 create mode 100644 pkgs/applications/audio/molot-lite/default.nix
 create mode 100644 pkgs/applications/audio/molot-lite/mono.nix
 create mode 100644 pkgs/applications/audio/molot-lite/stereo.nix

diff --git a/pkgs/applications/audio/molot-lite/base.nix b/pkgs/applications/audio/molot-lite/base.nix
new file mode 100644
index 000000000000..44880f74901a
--- /dev/null
+++ b/pkgs/applications/audio/molot-lite/base.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, unzip, lv2 }:
+
+rec {
+  version = "unstable-2014-04-23";
+
+  src = fetchurl {
+    # the source is zipped inside the repository, so this doesn't work:
+    # url = "mirror://sourceforge/molot/molot_src.zip";
+    url = "https://sourceforge.net/p/molot/code/ci/master/tree/molot_src.zip?format=raw";
+    sha256 = "1c47dwfgrmn9459px8s5zikcqyr0777v226qzcxlr6azlcjwr51b";
+  };
+
+  buildInputs = [ unzip lv2 ];
+
+  unpackPhase = "unzip $src";
+
+  installFlags = [ "INSTALL_DIR=$(out)/lib/lv2" ];
+
+  meta = with stdenv.lib; {
+    description = "a stereo and mono audio signal dynamic range compressor in LV2 format";
+    homepage = "https://sourceforge.net/projects/molot/";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.magnetophon ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/applications/audio/molot-lite/default.nix b/pkgs/applications/audio/molot-lite/default.nix
new file mode 100644
index 000000000000..bb858e10644b
--- /dev/null
+++ b/pkgs/applications/audio/molot-lite/default.nix
@@ -0,0 +1,14 @@
+{ stdenvNoCC, molot-mono-lite, molot-stereo-lite }:
+with stdenvNoCC.lib;
+
+
+stdenvNoCC.mkDerivation {
+  pname = "molot-lite";
+  version = molot-mono-lite.version;
+
+  buildCommand = ''
+    mkdir -p $out/lib/lv2/
+    ln -s ${makeLibraryPath [molot-mono-lite]}/lv2/Molot_Mono_Lite.lv2 $out/lib/lv2
+    ln -s ${makeLibraryPath [molot-stereo-lite]}/lv2/Molot_Stereo_Lite.lv2 $out/lib/lv2
+  '';
+}
diff --git a/pkgs/applications/audio/molot-lite/mono.nix b/pkgs/applications/audio/molot-lite/mono.nix
new file mode 100644
index 000000000000..dd2f0e3261aa
--- /dev/null
+++ b/pkgs/applications/audio/molot-lite/mono.nix
@@ -0,0 +1,18 @@
+{ stdenv, fetchurl, unzip, lv2 }:
+
+let
+  base = import ./base.nix { inherit stdenv fetchurl unzip lv2; };
+in
+stdenv.mkDerivation {
+  pname = "molot-mono-lite";
+
+  version = base.version;
+  src = base.src;
+  unpackPhase  = base.unpackPhase;
+  buildInputs = base.buildInputs;
+  installFlags = base.installFlags;
+
+  prePatch = ''
+   cd  Molot_Mono_Lite
+  '';
+}
diff --git a/pkgs/applications/audio/molot-lite/stereo.nix b/pkgs/applications/audio/molot-lite/stereo.nix
new file mode 100644
index 000000000000..3cf59868930f
--- /dev/null
+++ b/pkgs/applications/audio/molot-lite/stereo.nix
@@ -0,0 +1,18 @@
+{ stdenv, fetchurl, unzip, lv2 }:
+
+let
+  base = import ./base.nix { inherit stdenv fetchurl unzip lv2; };
+in
+stdenv.mkDerivation {
+  pname = "molot-stereo-lite";
+
+  version = base.version;
+  src = base.src;
+  unpackPhase  = base.unpackPhase;
+  buildInputs = base.buildInputs;
+  installFlags = base.installFlags;
+
+  prePatch = ''
+   cd  Molot_Stereo_Lite
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a15825b5a66..23465fb3f581 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21496,6 +21496,10 @@ in
 
   xmrig-proxy = callPackage ../applications/misc/xmrig/proxy.nix { };
 
+  molot-lite = callPackage ../applications/audio/molot-lite { };
+  molot-mono-lite = callPackage ../applications/audio/molot-lite/mono.nix { };
+  molot-stereo-lite = callPackage ../applications/audio/molot-lite/stereo.nix { };
+
   monkeysAudio = callPackage ../applications/audio/monkeys-audio { };
 
   monkeysphere = callPackage ../tools/security/monkeysphere { };
