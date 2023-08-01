From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfprint-2-tod1-broadcom: init at 5.8.012.0
Date: Tue, 01 Aug 2023 06:07:49 +0000
Message-ID: <246503.patch.b1739d7e4c04@nixpkgs.nixlore.dev>
In-Reply-To: <246503@nixpkgs.nixlore.dev>
References: <246503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246503/commits/b1739d7e4c0430bcf3dcd2d514a22d0dcb8696d2
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libfprint-2-tod1-broadcom/default.nix     | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/libraries/libfprint-2-tod1-broadcom/default.nix

diff --git a/pkgs/development/libraries/libfprint-2-tod1-broadcom/default.nix b/pkgs/development/libraries/libfprint-2-tod1-broadcom/default.nix
new file mode 100644
index 000000000000..c449da2a1e87
--- /dev/null
+++ b/pkgs/development/libraries/libfprint-2-tod1-broadcom/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, stdenv
+, fetchgit
+, libfprint-tod
+, openssl
+}:
+
+stdenv.mkDerivation {
+  pname = "libfprint-2-tod1-broadcom";
+  version = "5.12.018.0";
+
+  src = fetchgit {
+    url = "https://git.launchpad.net/~oem-solutions-engineers/libfprint-2-tod1-broadcom/+git/libfprint-2-tod1-broadcom";
+    rev = "86acc29291dbaf6216b7fadf50ef1e7222f6eb2a";
+    hash = "sha256-nCkAqAi1AD3qMIU3maMuOUY6zG6+wDkqUMaHEKcLTko=";
+  };
+
+  buildPhase = let
+    # We prepare our library path in the let clause to avoid it become part of the input of mkDerivation
+    libPath = lib.makeLibraryPath [
+      # libfprint-2-tod.so.1
+      libfprint-tod
+      # libcrypto.so.3
+      openssl
+    ];
+  in ''
+    patchelf --set-rpath "${libPath}" \
+      usr/lib/x86_64-linux-gnu/libfprint-2/tod-1/libfprint-2-tod-1-broadcom.so
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/libfprint-2/tod-1/"
+    mkdir -p "$out/lib/udev/rules.d/"
+    mkdir -p "$out/var/lib/fprint/fw/"
+    mkdir -p "$out/bin/"
+
+    cp usr/lib/x86_64-linux-gnu/libfprint-2/tod-1/libfprint-2-tod-1-broadcom.so "$out/lib/libfprint-2/tod-1/"
+    cp lib/udev/rules.d/60-libfprint-2-device-broadcom.rules "$out/lib/udev/rules.d/"
+    cp var/lib/fprint/fw/* "$out/var/lib/fprint/fw/"
+    cp debian/update-fw.py "$out/bin/"
+
+    runHook postInstall
+  '';
+
+  passthru.driverPath = "/lib/libfprint-2/tod-1";
+
+  meta = with lib; {
+    description = "Proprietary driver for the fingerprint reader on a few Dell Latitude models - direct from Dell's Ubuntu repo";
+    homepage = "https://git.launchpad.net/~oem-solutions-engineers/libfprint-2-tod1-broadcom/+git/libfprint-2-tod1-broadcom/";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ totoroot ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 877a88a0ff10..578b313c2b3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22403,6 +22403,8 @@ with pkgs;
 
   libfprint-tod = callPackage ../development/libraries/libfprint-tod { };
 
+  libfprint-2-tod1-broadcom = callPackage ../development/libraries/libfprint-2-tod1-broadcom { };
+
   libfprint-2-tod1-goodix = callPackage ../development/libraries/libfprint-2-tod1-goodix { };
 
   libfprint-2-tod1-goodix-550a = callPackage ../development/libraries/libfprint-2-tod1-goodix-550a { };
