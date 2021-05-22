From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airwindows: init at unstable-2022-01-29
Date: Sat, 22 May 2021 02:41:55 +0000
Message-ID: <123954.patch.3ddec205563c@nixpkgs.nixlore.dev>
In-Reply-To: <123954@nixpkgs.nixlore.dev>
References: <123954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123954/commits/3ddec205563c22c996594247603096753e053729
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/airwindows/default.nix | 64 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/applications/audio/airwindows/default.nix

diff --git a/pkgs/applications/audio/airwindows/default.nix b/pkgs/applications/audio/airwindows/default.nix
new file mode 100644
index 000000000000..d8d1b0409af2
--- /dev/null
+++ b/pkgs/applications/audio/airwindows/default.nix
@@ -0,0 +1,64 @@
+{ stdenv, lib, fetchFromGitHub, requireFile, fetchzip, cmake }:
+
+stdenv.mkDerivation rec {
+  pname = "airwindows";
+  version = "unstable-2022-01-29";
+
+  src = fetchFromGitHub {
+    owner = "airwindows";
+    repo = "airwindows";
+    rev = "f1e7313c284110347f2907ebe47ad1c03a9b2e9e";
+    sha256 = "sha256-3P65nnSTceSoFHSFkYLr5yXCyRGgV5Zg6L0R4wP7XTw=";
+  };
+
+  # equal to vst-sdk in ../oxefmsynth/default.nix
+  vst-sdk = stdenv.mkDerivation rec {
+    name = "vstsdk3610_11_06_2018_build_37";
+    src = fetchzip {
+      url = "https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/${name}.zip";
+      sha256 = "0da16iwac590wphz2sm5afrfj42jrsnkr1bxcy93lj7a369ildkj";
+    };
+    installPhase = ''
+      cp -r . $out
+    '';
+  };
+
+  airwindows-ports = stdenv.mkDerivation rec {
+    name = "airwindows-ports";
+    src = fetchFromGitHub {
+      owner = "ech2";
+      repo = "airwindows-ports";
+      rev = "0.4.0";
+      sha256 = "1ya4qbc63sb52nzisdapsydrnnpqnjsl5kgxibbr3dxf32474g89";
+    };
+    installPhase = "cp -r . $out";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  postPatch = ''
+    cd plugins/LinuxVST
+    mkdir -p include/vstsdk
+    cp -r ${airwindows-ports}/include/vstsdk/CMakeLists.txt include/vstsdk/
+    cp -r ${vst-sdk}/VST2_SDK/pluginterfaces include/vstsdk/pluginterfaces
+    cp -r ${vst-sdk}/VST2_SDK/public.sdk/source/vst2.x/* include/vstsdk/
+    chmod -R 755 include/vstsdk/pluginterfaces
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    for so_file in *.so; do
+      install -vDm 644 $so_file -t "$out/lib/lxvst"
+    done;
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Handsewn bespoke linuxvst plugins";
+    homepage = "https://www.airwindows.com/airwindows-linux/";
+    # airwindows is mit, but the vst sdk is unfree
+    licenses = with licenses; [ mit unfree ];
+    platforms = platforms.linux;
+    maintainers = [ maintainers.magnetophon ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4a599c7c177..3d102cf7320d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -976,6 +976,8 @@ with pkgs;
 
   airtame = callPackage ../applications/misc/airtame { };
 
+  airwindows = callPackage ../applications/audio/airwindows { };
+
   aj-snapshot  = callPackage ../applications/audio/aj-snapshot { };
 
   ajour = callPackage ../tools/games/ajour {
