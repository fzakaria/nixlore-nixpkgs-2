From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashprint: init at 5.6.1
Date: Tue, 04 Jul 2023 12:20:04 +0000
Message-ID: <241474.patch.8d2ae710d83a@nixpkgs.nixlore.dev>
In-Reply-To: <241474@nixpkgs.nixlore.dev>
References: <241474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241474/commits/8d2ae710d83a8ca3a62983da9747c859be6fa9ef
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/flashprint/default.nix | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/applications/misc/flashprint/default.nix

diff --git a/pkgs/applications/misc/flashprint/default.nix b/pkgs/applications/misc/flashprint/default.nix
new file mode 100644
index 000000000000..d8156ad27b10
--- /dev/null
+++ b/pkgs/applications/misc/flashprint/default.nix
@@ -0,0 +1,44 @@
+{ stdenv
+, lib
+, fetchurl
+, dpkg
+, autoPatchelfHook
+, libGLU
+, wrapQtAppsHook
+}:
+
+stdenv.mkDerivation {
+  pname = "flashprint";
+  version = "5.6.1";
+  src = fetchurl {
+    url = "https://en.fss.flashforge.com/10000/software/01e7742d5a721201cd33d4f8c083b63b.deb";
+    hash = "sha256-lvK4igv/L1zrqNtqbWtCyZrSZbkY8Ak/Li3NeVAH1YU=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook dpkg wrapQtAppsHook ];
+  buildInputs = [ libGLU ];
+
+  qtWrapperArgs = [ "--prefix QT_QPA_PLATFORM : xcb" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mv usr/* $out/
+    mv etc $out/
+    ln -s $out/share/FlashPrint5/FlashPrint $out/bin/
+    substituteInPlace $out/share/applications/FlashPrint5.desktop \
+        --replace 'Exec=/usr/share/FlashPrint5/FlashPrint' 'Exec=FlashPrint'
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "The 3d printing slicer by Flashforge";
+    homepage = "https://www.flashforge.com/download-center/63";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ annaaurora ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "FlashPrint";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7fdcdd20e589..67dc5506f19c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5359,6 +5359,8 @@ with pkgs;
 
   flashfocus = callPackage ../misc/flashfocus { };
 
+  flashprint = libsForQt5.callPackage ../applications/misc/flashprint/default.nix { };
+
   qt-video-wlr = libsForQt5.callPackage ../applications/misc/qt-video-wlr { };
 
   fwup = callPackage ../tools/misc/fwup {
