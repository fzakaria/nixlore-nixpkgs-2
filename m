From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svp-bin: init at 4.5.210-2
Date: Fri, 26 May 2023 19:16:55 +0000
Message-ID: <234281.patch.cd6c229aa38a@nixpkgs.nixlore.dev>
In-Reply-To: <234281@nixpkgs.nixlore.dev>
References: <234281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234281/commits/cd6c229aa38a997ecb4317c2566d5b364c2db099
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/svp-bin/default.nix | 92 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/applications/video/svp-bin/default.nix

diff --git a/pkgs/applications/video/svp-bin/default.nix b/pkgs/applications/video/svp-bin/default.nix
new file mode 100644
index 000000000000..83fd32a2d9a1
--- /dev/null
+++ b/pkgs/applications/video/svp-bin/default.nix
@@ -0,0 +1,92 @@
+{ lib
+, stdenvNoCC
+, autoPatchelfHook
+, avahi
+, fetchurl
+, libusb
+, ocl-icd
+, p7zip
+, python38
+, qtbase
+, vapoursynth
+, wrapQtAppsHook
+, xorg
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "svp-bin";
+  version = "4.5.210";
+  versionSuffix = "-2";
+
+  src = fetchurl {
+    url = "https://www.svp-team.com/files/svp4-linux.${version}${versionSuffix}.tar.bz2";
+    hash = "sha256-dY9uQ9jzTHiN2XSnOrXtHD11IIJW6t9BUzGGQFfZ+yg=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    wrapQtAppsHook
+    p7zip
+  ];
+
+  buildInputs = [
+    avahi
+    libusb
+    ocl-icd
+    python38
+    qtbase
+    vapoursynth
+    xorg.libX11
+  ];
+
+  dontStrip = true;
+
+  # Work around the "unpacker appears to have produced no directories"
+  sourceRoot = ".";
+
+  postUnpack = ''
+    echo "Finding 7z archives in installer..."
+    grep --only-matching --byte-offset --binary --text  $'7z\xBC\xAF\x27\x1C' "svp4-linux-64.run" |
+      cut -f1 -d: |
+      while read ofs; do dd if="svp4-linux-64.run" bs=1M iflag=skip_bytes status=none skip=$ofs of="bin-$ofs.7z"; done
+
+    echo "Extracting 7z archives from installer..."
+    for f in *.7z; do
+      7z -bd -bb0 -y x -o"extracted/" "$f" || true
+    done
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out"/{opt/svp,/bin,/share/licenses/svp}
+    mv "extracted/licenses" "$out/share/licenses/"
+    mv "extracted/"* "$out/opt/"
+    ln -s "$out/opt/SVPManager" "$out/bin/SVPManager"
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    patchelf \
+      --replace-needed "libQtWebApp.so.1" \
+      "$out/opt/extensions/libQtWebApp.so" \
+      "$out/opt/extensions/libsvpcast.so"
+    patchelf \
+      --replace-needed "libQtZeroConf.so.1" \
+      "$out/opt/extensions/libQtZeroConf.so" \
+      "$out/opt/extensions/libsvpcast.so"
+    patchelf \
+      --replace-needed "libPythonQt.so.1" \
+      "$out/opt/extensions/libPythonQt.so" \
+      "$out/opt/extensions/libsvptube.so"
+  '';
+
+  meta = with lib; {
+    description = "SmoothVideo Project converts any video to 60 fps (and even higher) in real time";
+    homepage = "https://www.svp-team.com/";
+    license = licenses.unfree;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ thiagokokada ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d54dd0a911f3..6100ea5d5a98 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1721,6 +1721,8 @@ with pkgs;
 
   supermin = callPackage ../tools/virtualization/supermin { };
 
+  svp-bin = libsForQt5.callPackage ../applications/video/svp-bin { };
+
   sx-go = callPackage ../tools/security/sx-go { };
 
   systeroid = callPackage ../tools/system/systeroid { };
