From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ica-securestore-pkcs11: init at 5.1.8
Date: Sat, 29 Oct 2022 18:42:13 +0000
Message-ID: <198511.patch.90cc51639a4d@nixpkgs.nixlore.dev>
In-Reply-To: <198511@nixpkgs.nixlore.dev>
References: <198511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198511/commits/90cc51639a4dce0dbccfa55146cf1c1b936a0712
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/security/ica-securestore/pkcs11.nix | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/tools/security/ica-securestore/pkcs11.nix

diff --git a/pkgs/tools/security/ica-securestore/pkcs11.nix b/pkgs/tools/security/ica-securestore/pkcs11.nix
new file mode 100644
index 000000000000..cf49fe9b9b90
--- /dev/null
+++ b/pkgs/tools/security/ica-securestore/pkcs11.nix
@@ -0,0 +1,52 @@
+{ stdenv
+, fetchurl
+, lib
+, dpkg
+, autoPatchelfHook
+, pcsclite
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ica-securestore-pkcs11";
+  version = "5.1.8";
+
+  src = fetchurl {
+    url = "http://ca.ica.cz/pub/SecureStore/linux/ica-securestore-pkcs11_${finalAttrs.version}-1_amd64.deb";
+    sha256 = "4kKsP7IkHnjUQVRHZSJ135OqJ4FIKfshPVFpWkIoyQY=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    pcsclite
+    stdenv.cc.cc.lib
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    dpkg-deb -x "$src" .
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/pkcs11"
+    cp -ar usr/lib/pkcs11/libICASecureStorePkcs11.so "$out/lib/pkcs11"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "ICA SecureStore Pkcs11 module";
+    homepage = "https://ica.cz";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ jtojnar ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 368a2ddb9f75..e8bda8a6fd68 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7838,6 +7838,8 @@ with pkgs;
 
   ibniz = callPackage ../tools/graphics/ibniz { };
 
+  ica-securestore-pkcs11 = callPackage ../tools/security/ica-securestore/pkcs11.nix { };
+
   icecast = callPackage ../servers/icecast { };
 
   icemon = libsForQt5.callPackage ../applications/networking/icemon { };
