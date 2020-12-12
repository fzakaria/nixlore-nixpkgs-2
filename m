From: =?utf-8?q?Eduardo_S=C3=A1nchez_Mu=C3=B1oz?= <esm@eduardosm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] configuradorfnmt: init at 1.0.1
Date: Sat, 12 Dec 2020 18:43:11 +0000
Message-ID: <106776.patch.c57485ffbfa5@nixpkgs.nixlore.dev>
In-Reply-To: <106776@nixpkgs.nixlore.dev>
References: <106776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106776/commits/c57485ffbfa585024ced7ec52f064e240769b6b9
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../security/configuradorfnmt/default.nix     | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/tools/security/configuradorfnmt/default.nix

diff --git a/pkgs/tools/security/configuradorfnmt/default.nix b/pkgs/tools/security/configuradorfnmt/default.nix
new file mode 100644
index 000000000000..26205c733290
--- /dev/null
+++ b/pkgs/tools/security/configuradorfnmt/default.nix
@@ -0,0 +1,53 @@
+{ stdenv, fetchurl, makeDesktopItem, dpkg, bash, jre, pcsclite }:
+
+stdenv.mkDerivation rec {
+  pname = "configuradorfnmt";
+  version = "1.0.1";
+
+  src = fetchurl {
+    i686-linux = {
+      url = "https://descargas.cert.fnmt.es/Linux/configuradorfnmt_${version}-0_i386.deb";
+      sha256 = "1g99gsv818wvj581b425svbnizjqqqw17bc70b3lkr8igbnpiilb";
+    };
+    x86_64-linux = {
+      url = "https://descargas.cert.fnmt.es/Linux/configuradorfnmt_${version}-0_amd64.deb";
+      sha256 = "0f7kfipmrmsahrr6p3783vdqq7vmgkjgqqgnznwjnlzj2y0gafhw";
+    };
+  }.${stdenv.hostPlatform.system};
+
+  desktopItem = makeDesktopItem {
+    name = "configuradorfnmt";
+    desktopName = "Configurador FNMT";
+    exec = "configuradorfnmt %u";
+    icon = "configuradorfnmt";
+    mimeType = "x-scheme-handler/fnmtcr;";
+    categories = "Utility;";
+  };
+
+  buildInputs = [ bash jre pcsclite ];
+  nativeBuildInputs = [ dpkg ];
+
+  unpackPhase = "dpkg-deb -x $src .";
+
+  installPhase = ''
+    install -Dm644 usr/lib/configuradorfnmt/configuradorfnmt.jar $out/share/configuradorfnmt/configuradorfnmt.jar
+    install -Dm644 usr/lib/configuradorfnmt/configuradorfnmt.png $out/share/pixmaps/configuradorfnmt.png
+
+    install -d $out/bin
+    cat > $out/bin/configuradorfnmt <<EOF
+    #!${bash}/bin/sh
+    ${jre}/bin/java -Dsun.security.smartcardio.library=${stdenv.lib.getLib pcsclite}/lib/libpcsclite.so.1 -jar $out/share/configuradorfnmt/configuradorfnmt.jar
+    EOF
+    chmod +x $out/bin/configuradorfnmt
+
+    mkdir -p $out/share/applications
+    ln -s ${desktopItem}/share/applications/* $out/share/applications/
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Tool to get keys and certificates from Spain's FNMT";
+    homepage = "https://www.sede.fnmt.gob.es/descargas/descarga-software/instalacion-software-generacion-de-claves";
+    license = licenses.unfree;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be0c6266c4b9..85ba8188584d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1062,6 +1062,8 @@ in
 
   bitwarden_rs-vault = callPackage ../tools/security/bitwarden_rs/vault.nix { };
 
+  configuradorfnmt = callPackage ../tools/security/configuradorfnmt { };
+
   bmap-tools = callPackage ../tools/misc/bmap-tools { };
 
   bonnie = callPackage ../tools/filesystems/bonnie { };
