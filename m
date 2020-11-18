From: "Nikolay Korotkiy" <sikmir@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svkbd: init at 0.2.2
Date: Wed, 18 Nov 2020 07:35:13 +0000
Message-ID: <104147.patch.5e2d683c1828@nixpkgs.nixlore.dev>
In-Reply-To: <104147@nixpkgs.nixlore.dev>
References: <104147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104147/commits/5e2d683c1828675c2f56e4d7023604f0e1066e3a
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/svkbd/default.nix | 39 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/tools/X11/svkbd/default.nix

diff --git a/pkgs/tools/X11/svkbd/default.nix b/pkgs/tools/X11/svkbd/default.nix
new file mode 100644
index 000000000000..772ef3c4df83
--- /dev/null
+++ b/pkgs/tools/X11/svkbd/default.nix
@@ -0,0 +1,39 @@
+{ stdenv
+, lib
+, fetchurl
+, pkg-config
+, libX11
+, libXft
+, libXtst
+, libXi
+, libXinerama
+, layout ? "mobile-intl"
+}:
+
+assert lib.assertOneOf "layout" layout [ "mobile-intl" "mobile-plain" "de" "en" "ru" "sh" "arrows" ];
+
+stdenv.mkDerivation rec {
+  pname = "svkbd";
+  version = "0.3";
+
+  src = fetchurl {
+    url = "https://dl.suckless.org/tools/svkbd-${version}.tar.gz";
+    sha256 = "108khx665d7dlzs04iy4g1nw3fyqpy6kd0afrwiapaibgv4xhfsk";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libX11 libXft libXtst libXi libXinerama ];
+
+  makeFlags = [ "LAYOUT=${layout}" ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = with lib; {
+    description = "Simple Virtual Keyboard";
+    homepage = "https://tools.suckless.org/x/svkbd/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sikmir ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fbd03d2edf3a..0612ab4dec25 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13197,6 +13197,8 @@ in
 
   sselp = callPackage ../tools/X11/sselp{ };
 
+  svkbd = callPackage ../tools/X11/svkbd { };
+
   stm32cubemx = callPackage ../development/tools/misc/stm32cubemx { };
 
   stm32flash = callPackage ../development/tools/misc/stm32flash { };
