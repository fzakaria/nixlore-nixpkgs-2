From: =?utf-8?q?Eduardo_S=C3=A1nchez_Mu=C3=B1oz?= <esm@eduardosm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autofirma: init at 1.6.5
Date: Sat, 12 Dec 2020 18:41:23 +0000
Message-ID: <106775.patch.e1e3c5ec85a4@nixpkgs.nixlore.dev>
In-Reply-To: <106775@nixpkgs.nixlore.dev>
References: <106775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106775/commits/e1e3c5ec85a453afdfe87454beadd626e364224c
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/autofirma/default.nix | 58 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/tools/security/autofirma/default.nix

diff --git a/pkgs/tools/security/autofirma/default.nix b/pkgs/tools/security/autofirma/default.nix
new file mode 100644
index 000000000000..bb4017e027c8
--- /dev/null
+++ b/pkgs/tools/security/autofirma/default.nix
@@ -0,0 +1,58 @@
+{ stdenv, fetchurl, makeDesktopItem, unzip, dpkg, bash, jre8 }:
+
+stdenv.mkDerivation rec {
+  pname = "autofirma";
+  version = "1.6.5";
+
+  src = fetchurl {
+    url = "https://estaticos.redsara.es/comunes/autofirma/currentversion/AutoFirma_Linux.zip";
+    sha256 = "1zys8sl03fbh9w8b2kv7xldfsrz53yrhjw3yn45bdxzpk7yh4f5j";
+  };
+
+  desktopItem = makeDesktopItem {
+    name = "AutoFirma";
+    desktopName = "AutoFirma";
+    exec = "AutoFirma %u";
+    icon = "AutoFirma";
+    mimeType = "x-scheme-handler/afirma;";
+    categories = "Office;";
+  };
+
+  buildInputs = [ bash jre8 ];
+  nativeBuildInputs = [ unzip dpkg jre8 ];
+
+  unpackPhase = ''
+    unzip $src AutoFirma_${builtins.replaceStrings ["."] ["_"] version}.deb
+    dpkg-deb -x AutoFirma_${builtins.replaceStrings ["."] ["_"] version}.deb .
+  '';
+
+  buildPhase = ''
+    ${jre8}/bin/java -jar usr/lib/AutoFirma/AutoFirmaConfigurador.jar
+  '';
+
+  installPhase = ''
+    install -Dm644 usr/lib/AutoFirma/AutoFirma.jar $out/share/AutoFirma/AutoFirma.jar
+    install -Dm644 usr/lib/AutoFirma/AutoFirmaConfigurador.jar $out/share/AutoFirma/AutoFirmaConfigurador.jar
+    install -Dm644 usr/share/AutoFirma/AutoFirma.svg $out/share/AutoFirma/AutoFirma.svg
+    install -Dm644 usr/lib/AutoFirma/AutoFirma.png $out/share/pixmaps/AutoFirma.png
+
+    install -d $out/bin
+    cat > $out/bin/AutoFirma <<EOF
+    #!${bash}/bin/sh
+    ${jre8}/bin/java -jar $out/share/AutoFirma/AutoFirma.jar $*
+    EOF
+    chmod +x $out/bin/AutoFirma
+
+    install -Dm644 usr/lib/AutoFirma/AutoFirma_ROOT.cer $out/share/ca-certificates/trust-source/anchors/AutoFirma_ROOT.cer
+
+    mkdir -p $out/share/applications
+    ln -s ${desktopItem}/share/applications/* $out/share/applications/
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Spanish Government digital signature tool";
+    homepage = "https://firmaelectronica.gob.es/Home/Ciudadanos/Aplicaciones-Firma.html";
+    license = with licenses; [ gpl2Only eupl11 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be0c6266c4b9..27707cb8381a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1321,6 +1321,8 @@ in
 
   asc-key-to-qr-code-gif = callPackage ../tools/security/asc-key-to-qr-code-gif { };
 
+  autofirma = callPackage ../tools/security/autofirma { };
+
   gopass = callPackage ../tools/security/gopass { };
 
   gospider = callPackage ../tools/security/gospider { };
