From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enlightenment.evisum: init at 0.5.6
Date: Mon, 14 Sep 2020 20:25:34 +0000
Message-ID: <97997.patch.c0064c3c22ed@nixpkgs.nixlore.dev>
In-Reply-To: <97997@nixpkgs.nixlore.dev>
References: <97997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97997/commits/c0064c3c22ed62acc91ebdf24a19ad0c18ef1bf2
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/default.nix       |  1 +
 .../desktops/enlightenment/evisum/default.nix | 29 +++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/desktops/enlightenment/evisum/default.nix

diff --git a/pkgs/desktops/enlightenment/default.nix b/pkgs/desktops/enlightenment/default.nix
index 5c6a64b1f33d..80b4eb58ab57 100644
--- a/pkgs/desktops/enlightenment/default.nix
+++ b/pkgs/desktops/enlightenment/default.nix
@@ -8,6 +8,7 @@
 
   #### APPLICATIONS
   econnman = callPackage ./econnman { };
+  evisum = callPackage ./evisum { };
   terminology = callPackage ./terminology { };
   rage = callPackage ./rage { };
   ephoto = callPackage ./ephoto { };
diff --git a/pkgs/desktops/enlightenment/evisum/default.nix b/pkgs/desktops/enlightenment/evisum/default.nix
new file mode 100644
index 000000000000..7b97d871e60b
--- /dev/null
+++ b/pkgs/desktops/enlightenment/evisum/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchurl, meson, ninja, pkg-config, efl }:
+
+stdenv.mkDerivation rec {
+  pname = "evisum";
+  version = "0.5.6";
+
+  src = fetchurl {
+    url = "https://download.enlightenment.org/rel/apps/${pname}/${pname}-${version}.tar.xz";
+    sha256 = "1l8pym7738kncvic5ga03sj9d5igigvmcxa9lbg47z2yvdjwzv97";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    efl
+  ];
+
+  meta = with stdenv.lib; {
+    description = "System and process monitor written with EFL";
+    homepage = "https://www.enlightenment.org";
+    license = with licenses; [ isc ];
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ romildo ];
+  };
+}
