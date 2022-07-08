From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "tintin: remove due to lack of maintainers"
Date: Fri, 08 Jul 2022 16:30:12 +0000
Message-ID: <180741.patch.1029cad4d5a2@nixpkgs.nixlore.dev>
In-Reply-To: <180741@nixpkgs.nixlore.dev>
References: <180741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180741/commits/1029cad4d5a218dab74325d23584ac01d2cec7d7
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 58eae5a47e4067acb18a7e52d1896141062d69b2.
---
 pkgs/games/tintin/default.nix   | 35 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 +-
 2 files changed, 36 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/games/tintin/default.nix

diff --git a/pkgs/games/tintin/default.nix b/pkgs/games/tintin/default.nix
new file mode 100644
index 000000000000..aac7cf8f6ab4
--- /dev/null
+++ b/pkgs/games/tintin/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchurl, lib, zlib, pcre
+, memorymappingHook, memstreamHook
+, tlsSupport ? true, gnutls ? null
+# ^ set { tlsSupport = false; } to reduce closure size by ~= 18.6 MB
+}:
+
+assert tlsSupport -> gnutls != null;
+
+stdenv.mkDerivation rec {
+  pname = "tintin";
+  version = "2.02.12";
+
+  src = fetchurl {
+    url    = "mirror://sourceforge/tintin/tintin-${version}.tar.gz";
+    sha256 = "sha256-tvn9TywefNyM/0Fy16gAFJYbA5Q4DO2RgiCdw014GgA=";
+  };
+
+  nativeBuildInputs = lib.optional tlsSupport gnutls.dev;
+  buildInputs = [ zlib pcre ]
+    ++ lib.optionals (stdenv.system == "x86_64-darwin") [ memorymappingHook memstreamHook ]
+    ++ lib.optional tlsSupport gnutls;
+
+  preConfigure = ''
+    cd src
+  '';
+
+  meta = with lib; {
+    description = "A free MUD client for macOS, Linux and Windows";
+    homepage    = "http://tintin.sourceforge.net";
+    license     = licenses.gpl2;
+    maintainers = with maintainers; [ lovek323 ];
+    mainProgram = "tt++";
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index de50a74f5cea..553aca6619f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33114,7 +33114,7 @@ with pkgs;
 
   tibia = pkgsi686Linux.callPackage ../games/tibia { };
 
-  tintin = throw "tintin has been removed due to lack of maintainers";
+  tintin = callPackage ../games/tintin { };
 
   tinyfugue = callPackage ../games/tinyfugue { };
 
