From: "Vilsol" <me@vil.so>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] latvia-eid-middleware: init at 2.1.1
Date: Fri, 01 Sep 2023 07:40:03 +0000
Message-ID: <252719.patch.0facb03e8096@nixpkgs.nixlore.dev>
In-Reply-To: <252719@nixpkgs.nixlore.dev>
References: <252719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252719/commits/0facb03e8096e4be7fbd4c2d50e9650f6b15d9c0
X-GitHub-Login: Vilsol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/latvia-eid-middleware/default.nix    | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/tools/misc/latvia-eid-middleware/default.nix

diff --git a/pkgs/tools/misc/latvia-eid-middleware/default.nix b/pkgs/tools/misc/latvia-eid-middleware/default.nix
new file mode 100644
index 0000000000000..5469d0dcab3d9
--- /dev/null
+++ b/pkgs/tools/misc/latvia-eid-middleware/default.nix
@@ -0,0 +1,45 @@
+{ lib, stdenv, fetchurl, pkgs, autoPatchelfHook }:
+
+stdenv.mkDerivation rec {
+  pname = "latvia-eid-middleware";
+  version = "2.1.1";
+
+  src = fetchurl {
+    url = "https://www.eparaksts.lv/files/ep3updates/debian/pool/eparaksts/l/latvia-eid-middleware/latvia-eid-middleware_${version}-1_amd64.deb";
+    sha256 = "sha256-k91y90INXeiRGm5ATW9k0094c72Yij23afSLGGRk0Lg=";
+  };
+
+  nativeBuildInputs = [
+    pkgs.dpkg
+    autoPatchelfHook
+  ];
+
+  buildInputs = with pkgs; [
+    at-spi2-atk
+    glib
+    gtk2
+    gcc
+    libGLU
+    pcsclite
+    xorg.libSM
+    xorg.libXxf86vm
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r ./opt/latvia-eid/* $out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Middleware for using Latvia-eid smart cards.";
+    homepage = "https://www.pmlp.gov.lv";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ vilsol ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e23480a1a37a..b3bc66b16e033 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31539,6 +31539,8 @@ with pkgs;
 
   eos-installer = callPackage ../applications/misc/eos-installer { };
 
+  latvia-eid-middleware = callPackage ../tools/misc/latvia-eid-middleware { };
+
   epdfview = callPackage ../applications/misc/epdfview { };
 
   epeg = callPackage ../applications/graphics/epeg { };
