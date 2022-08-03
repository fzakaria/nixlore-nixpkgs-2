From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maltego: init at 4.3.0
Date: Wed, 03 Aug 2022 19:59:59 +0000
Message-ID: <185046.patch.c3116960afee@nixpkgs.nixlore.dev>
In-Reply-To: <185046@nixpkgs.nixlore.dev>
References: <185046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185046/commits/c3116960afeea68826d817abf0f2cce1f2ebbf2d
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/maltego/default.nix | 65 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/tools/security/maltego/default.nix

diff --git a/pkgs/tools/security/maltego/default.nix b/pkgs/tools/security/maltego/default.nix
new file mode 100644
index 000000000000..6c1929a93d61
--- /dev/null
+++ b/pkgs/tools/security/maltego/default.nix
@@ -0,0 +1,65 @@
+{ lib, stdenvNoCC, fetchzip, makeWrapper, jre, bash, gawk, icoutils, copyDesktopItems, makeDesktopItem }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "maltego";
+  version = "4.3.0";
+
+  src = fetchzip {
+    url = "https://maltego-downloads.s3.us-east-2.amazonaws.com/linux/Maltego.v${version}.linux.zip";
+    sha256 = "1xflh5vyl6dqbzsam3m0larsrgnwgzikqsfmg77y5qy3nyfa15gf";
+  };
+
+  postPatch = ''
+    substituteInPlace bin/maltego \
+      --replace "/bin/bash" "${bash}/bin/bash" \
+      --replace "/usr/bin/awk" "${gawk}/bin/awk"
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      desktopName = "Maltego";
+      exec = pname;
+      icon = pname;
+      comment = "An open source intelligence and forensics application";
+      categories = [ "Network" "Security" ];
+      startupNotify = false;
+    })
+  ];
+
+  nativeBuildInputs = [
+    icoutils
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share share/icons/hicolor/48x48/apps
+    cp -r . $out/share/maltego
+
+    icotool -x bin/maltego.ico
+    for size in 16 24 32 48 64 128 256
+    do
+      mkdir -p $out/share/icons/hicolor/$size\x$size/apps
+      cp maltego_*_$size\x$size\x32.png $out/share/icons/hicolor/$size\x$size/apps/maltego.png
+    done
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeWrapper $out/share/maltego/bin/maltego $out/bin/maltego \
+      --chdir $out/share/maltego/bin \
+      --prefix PATH : "${lib.makeBinPath [ jre ]}"
+  '';
+
+  meta = with lib; {
+    description = "An open source intelligence and forensics application, enabling to easily gather information about DNS, domains, IP addresses, websites, persons, etc.";
+    homepage = "https://www.maltego.com/";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ emilytrau ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b942c9368456..d34f456247ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4168,6 +4168,8 @@ with pkgs;
 
   maliit-keyboard = libsForQt5.callPackage ../applications/misc/maliit-keyboard { };
 
+  maltego = callPackage ../tools/security/maltego { };
+
   mandown = callPackage ../tools/misc/mandown { };
 
   mapcidr = callPackage ../tools/misc/mapcidr { };
