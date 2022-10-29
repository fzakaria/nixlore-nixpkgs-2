From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ica-securestore: init at 6.3.3
Date: Sat, 29 Oct 2022 18:42:14 +0000
Message-ID: <198511.patch.5f74a7905520@nixpkgs.nixlore.dev>
In-Reply-To: <198511@nixpkgs.nixlore.dev>
References: <198511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198511/commits/5f74a7905520fdf66adce92cfce6a09bf5f024df
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../security/ica-securestore/default.nix      | 67 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/tools/security/ica-securestore/default.nix

diff --git a/pkgs/tools/security/ica-securestore/default.nix b/pkgs/tools/security/ica-securestore/default.nix
new file mode 100644
index 000000000000..7e53c7d1a9b4
--- /dev/null
+++ b/pkgs/tools/security/ica-securestore/default.nix
@@ -0,0 +1,67 @@
+{ stdenv
+, fetchurl
+, lib
+, dpkg
+, makeWrapper
+, autoPatchelfHook
+, ica-securestore-pkcs11
+, libsForQt5
+, curl
+, pcsclite
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ica-securestore";
+  version = "6.3.3";
+
+  src = fetchurl {
+    url = "http://ca.ica.cz/pub/SecureStore/linux/ica-securestore_${finalAttrs.version}-1_amd64.deb";
+    sha256 = "m/pP6J2OrPPnm0C4hsUZnA+FDYFO+c7LAjbddRAt6zE=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qtgraphicaleffects
+    libsForQt5.wrapQtAppsHook
+    curl
+    pcsclite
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
+  postPatch = ''
+    substituteInPlace etc/ICA/cz.ica.SecureStore.ini \
+      --replace "/usr/lib/pkcs11/libICASecureStorePkcs11.so" "${ica-securestore-pkcs11}/lib/pkcs11/libICASecureStorePkcs11.so"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/bin"
+    cp -ar usr/share "$out/share"
+    cp -ar etc "$out/etc"
+    cp opt/ICASecureStore/bin/SecureStore "$out/bin/ICASecureStore"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Manager for I.CA Starcos smart cards";
+    homepage = "https://ica.cz";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ jtojnar ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8bda8a6fd68..09603d1c86d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7838,6 +7838,8 @@ with pkgs;
 
   ibniz = callPackage ../tools/graphics/ibniz { };
 
+  ica-securestore = callPackage ../tools/security/ica-securestore { };
+
   ica-securestore-pkcs11 = callPackage ../tools/security/ica-securestore/pkcs11.nix { };
 
   icecast = callPackage ../servers/icecast { };
