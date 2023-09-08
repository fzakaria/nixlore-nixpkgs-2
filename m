From: "Matthew Leach" <dev@mattleach.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfprint-tod1-broadcom: init
Date: Fri, 08 Sep 2023 19:59:39 +0000
Message-ID: <254086.patch.c42948d0cb18@nixpkgs.nixlore.dev>
In-Reply-To: <254086@nixpkgs.nixlore.dev>
References: <254086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254086/commits/c42948d0cb183e6bc6f84b87f5ae621eea3f11db
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add package for broadcom finger print sensor firmware.
---
 .../libfprint-2-tod1-broadcom/default.nix     | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/libraries/libfprint-2-tod1-broadcom/default.nix

diff --git a/pkgs/development/libraries/libfprint-2-tod1-broadcom/default.nix b/pkgs/development/libraries/libfprint-2-tod1-broadcom/default.nix
new file mode 100644
index 000000000000..f79651b480a0
--- /dev/null
+++ b/pkgs/development/libraries/libfprint-2-tod1-broadcom/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, lib, fetchgit, libfprint-tod, openssl }:
+
+stdenv.mkDerivation {
+  pname = "libfprint-2-tod1-broadcom";
+  version = "22.04";
+
+  src = fetchgit {
+    url = "https://git.launchpad.net/~oem-solutions-engineers/libfprint-2-tod1-broadcom/+git/libfprint-2-tod1-broadcom";
+    rev = "86acc29291dbaf6216b7fadf50ef1e7222f6eb2a"; # Head of 'jammy' 22.04 branch
+    sha256 = "sha256-nCkAqAi1AD3qMIU3maMuOUY6zG6+wDkqUMaHEKcLTko=";
+  };
+
+  buildPhase = ''
+    patchelf \
+      --set-rpath ${lib.makeLibraryPath [ libfprint-tod openssl ]} \
+      usr/lib/x86_64-linux-gnu/libfprint-2/tod-1/libfprint-2-tod-1-broadcom.so
+  '';
+
+  installPhase = ''
+    mkdir -p "$out/lib/libfprint-2/tod-1/"
+    mkdir -p "$out/lib/udev/rules.d/"
+    mkdir -p "$out/var/lib/fprint/fw/"
+
+    cp usr/lib/x86_64-linux-gnu/libfprint-2/tod-1/libfprint-2-tod-1-broadcom.so "$out/lib/libfprint-2/tod-1/"
+    cp lib/udev/rules.d/60-libfprint-2-device-broadcom.rules "$out/lib/udev/rules.d/"
+    cp var/lib/fprint/fw/* "$out/var/lib/fprint/fw/"
+  '';
+
+  passthru.driverPath = "/lib/libfprint-2/tod-1";
+
+  meta = with lib; {
+    description = "Broadcom driver module for libfprint-2-tod Touch OEM Driver";
+    homepage = "https://git.launchpad.net/~oem-solutions-engineers/libfprint-2-tod1-broadcom/+git/libfprint-2-tod1-broadcom/";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ grahamc ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 03e9dfa09129..a477e7a9d495 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22875,6 +22875,8 @@ with pkgs;
 
   libfprint-tod = callPackage ../development/libraries/libfprint-tod { };
 
+  libfprint-2-tod1-broadcom = callPackage ../development/libraries/libfprint-2-tod1-broadcom { };
+
   libfprint-2-tod1-goodix = callPackage ../development/libraries/libfprint-2-tod1-goodix { };
 
   libfprint-2-tod1-goodix-550a = callPackage ../development/libraries/libfprint-2-tod1-goodix-550a { };
