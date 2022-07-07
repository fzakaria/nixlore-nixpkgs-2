From: =?utf-8?q?Sebastian_Reu=C3=9Fe?= <seb@schattenkopie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zint: init at 2.11.0
Date: Thu, 07 Jul 2022 05:45:10 +0000
Message-ID: <180425.patch.ef275f7af5c8@nixpkgs.nixlore.dev>
In-Reply-To: <180425@nixpkgs.nixlore.dev>
References: <180425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180425/commits/ef275f7af5c80e2a7008be03fcd8e7cca318d5a4
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/zint/default.nix | 28 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/libraries/zint/default.nix

diff --git a/pkgs/development/libraries/zint/default.nix b/pkgs/development/libraries/zint/default.nix
new file mode 100644
index 000000000000..90b5788ddcf3
--- /dev/null
+++ b/pkgs/development/libraries/zint/default.nix
@@ -0,0 +1,28 @@
+{ cmake, qt6, withGui ? true, lib, stdenv, fetchFromGitHub }:
+stdenv.mkDerivation rec {
+  pname = "zint";
+  version = "2.11.0";
+
+  src = fetchFromGitHub {
+    owner = "zint";
+    repo = "zint";
+    rev = version;
+    sha256 = "sha256-DtfyXBBEDcltGUAutHl/ksRTTYmS7Ll9kjfgD7NmBbA=";
+  };
+
+  nativeBuildInputs = [ cmake ] ++ lib.optionals withGui [ qt6.wrapQtAppsHook ];
+  buildInputs = lib.optionals withGui (with qt6; [ qtbase qttools ]);
+
+  meta = with lib; {
+    description = "A barcode encoding library plus CLI and GUI frontends";
+    longDescription = ''
+      A barcode encoding library supporting over 50 symbologies including Code 128,
+      Data Matrix, USPS OneCode, EAN-128, UPC/EAN, ITF, QR Code, Code 16k, PDF417,
+      MicroPDF417, LOGMARS, Maxicode, GS1 DataBar, Aztec, Composite Symbols and more
+    '';
+    homepage = "https://zint.github.io";
+    license = licenses.gpl3Plus;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ eigengrau ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aeb012220a58..67336ee52239 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21651,6 +21651,8 @@ with pkgs;
 
   zimlib = callPackage ../development/libraries/zimlib { };
 
+  zint = callPackage ../development/libraries/zint { };
+
   zita-convolver = callPackage ../development/libraries/audio/zita-convolver { };
 
   zita-alsa-pcmi = callPackage ../development/libraries/audio/zita-alsa-pcmi { };
