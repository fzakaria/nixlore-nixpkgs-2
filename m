From: "Candy Cloud" <candyc1oud@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-verge: init at 1.2.2
Date: Mon, 23 Jan 2023 08:45:09 +0000
Message-ID: <212228.patch.e40a69186591@nixpkgs.nixlore.dev>
In-Reply-To: <212228@nixpkgs.nixlore.dev>
References: <212228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212228/commits/e40a69186591478d0e93abb064e4cafbd13dca8d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/clash-verge/default.nix        | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/applications/networking/clash-verge/default.nix

diff --git a/pkgs/applications/networking/clash-verge/default.nix b/pkgs/applications/networking/clash-verge/default.nix
new file mode 100644
index 000000000000..70cfdbed5c1c
--- /dev/null
+++ b/pkgs/applications/networking/clash-verge/default.nix
@@ -0,0 +1,56 @@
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
+, clash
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
+  ];
+
+  unpackCmd = "dpkg -x $src source";
+
+  installPhase = ''
+    mv usr $out
+    rm $out/bin/clash
+    wrapProgram $out/bin/clash-verge \
+      --prefix PATH : ${lib.makeBinPath [ clash ]} \
+  '';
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
index 649e19e17661..e28da9281137 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3913,6 +3913,8 @@ with pkgs;
 
   clash-geoip = callPackage ../data/misc/clash-geoip { };
 
+  clash-verge = callPackage ../applications/networking/clash-verge { };
+
   clevercsv = with python3Packages; toPythonApplication clevercsv;
 
   clevis = callPackage ../tools/security/clevis {
