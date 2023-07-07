From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaleidoscope: init at 4.0.5-3923
Date: Fri, 07 Jul 2023 12:32:19 +0000
Message-ID: <242055.patch.b528607cb4a0@nixpkgs.nixlore.dev>
In-Reply-To: <242055@nixpkgs.nixlore.dev>
References: <242055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242055/commits/b528607cb4a010c9af7cb9bedd07c4904d9faae8
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/kaleidoscope/default.nix             | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/misc/kaleidoscope/default.nix

diff --git a/pkgs/applications/misc/kaleidoscope/default.nix b/pkgs/applications/misc/kaleidoscope/default.nix
new file mode 100644
index 000000000000..9214da420990
--- /dev/null
+++ b/pkgs/applications/misc/kaleidoscope/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, unzip
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "kaleidoscope";
+  version = "4.0.5-3923";
+
+  src = fetchurl {
+    url = "https://updates.kaleidoscope.app/v${lib.versions.major finalAttrs.version}/prod/Kaleidoscope-${finalAttrs.version}.app.zip";
+    sha256 = "066p3ifxgn7kckc3qgbbj7mpdsacb5mi70vd68avdypn9wvrm3jd";
+  };
+  dontUnpack = true;
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications $out/bin
+    unzip -d $out/Applications $src
+    ln -s ../Applications/Kaleidoscope.app/Contents/MacOS/ksdiff $out/bin/ksdiff
+
+    runHook postInstall
+  '';
+  dontPatchShebangs = true;
+
+  meta = with lib; {
+    description = "Spot and merge differences in text and image files or folders";
+    homepage = "https://kaleidoscope.app";
+    license = licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ emilytrau Enzime ];
+    platforms = platforms.darwin;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6fac932b641..b81bac337761 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32352,6 +32352,8 @@ with pkgs;
 
   kail = callPackage ../tools/networking/kail {  };
 
+  kaleidoscope = libsForQt5.callPackage ../applications/misc/kaleidoscope { };
+
   kapitonov-plugins-pack = callPackage ../applications/audio/kapitonov-plugins-pack { };
 
   kapow = libsForQt5.callPackage ../applications/misc/kapow { };
