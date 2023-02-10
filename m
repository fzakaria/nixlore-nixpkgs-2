From: "Candy Cloud" <candyc1oud@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-verge: init at 1.2.2
Date: Fri, 10 Feb 2023 09:16:43 +0000
Message-ID: <215660.patch.b296765f917f@nixpkgs.nixlore.dev>
In-Reply-To: <215660@nixpkgs.nixlore.dev>
References: <215660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215660/commits/b296765f917f799e07ce022f6f50260c06cb5fb8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/clash-verge/default.nix        | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/applications/networking/clash-verge/default.nix

diff --git a/pkgs/applications/networking/clash-verge/default.nix b/pkgs/applications/networking/clash-verge/default.nix
new file mode 100644
index 000000000000..274bff5424ee
--- /dev/null
+++ b/pkgs/applications/networking/clash-verge/default.nix
@@ -0,0 +1,61 @@
+{ lib
+, stdenv
+, fetchurl
+, dpkg
+, autoPatchelfHook
+, makeWrapper
+, webkitgtk
+, gtk3
+, gdk-pixbuf
+, cairo
+, glib
+, openssl
+, libayatana-appindicator
+, clash
+, nix-update-script
+}:
+
+stdenv.mkDerivation rec {
+  pname = "clash-verge";
+  version = "1.2.2";
+
+  src = fetchurl {
+    url = "https://github.com/zzzgydi/clash-verge/releases/download/v${version}/clash-verge_${version}_amd64.deb";
+    sha256 = "sha256-ZUjd1aK4PLZm3ieQnYNulgVdAB1d6GchKOy6iQWgzz0=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+    dpkg
+  ];
+
+  buildInputs = [
+    webkitgtk
+    gtk3
+    gdk-pixbuf
+    cairo
+    glib
+    openssl
+    libayatana-appindicator
+  ];
+
+  unpackCmd = "dpkg -x $src source";
+
+  installPhase = ''
+    mv usr $out
+    rm $out/bin/clash
+    wrapProgram $out/bin/clash-verge \
+      --prefix PATH : ${lib.makeBinPath [ clash ]}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "A Clash GUI based on tauri";
+    maintainers = with maintainers; [ candyc1oud ];
+    license = licenses.gpl3Only;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61ba2baf133c..fe8ae3d16d3d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3978,6 +3978,8 @@ with pkgs;
 
   clash-geoip = callPackage ../data/misc/clash-geoip { };
 
+  clash-verge = callPackage ../applications/networking/clash-verge { };
+
   clevercsv = with python3Packages; toPythonApplication clevercsv;
 
   clevis = callPackage ../tools/security/clevis {
