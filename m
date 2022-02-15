From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] tinyemu: 2018-09-23 -> 2019-12-21
Date: Tue, 15 Feb 2022 13:11:23 +0000
Message-ID: <160165.patch.cb50e4d9a95e@nixpkgs.nixlore.dev>
In-Reply-To: <160165@nixpkgs.nixlore.dev>
References: <160165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160165/commits/cb50e4d9a95e8b8331267846786897008b5b0e81
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/tinyemu/default.nix             | 36 ++++++++++++++-----
 1 file changed, 27 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/emulators/tinyemu/default.nix b/pkgs/applications/emulators/tinyemu/default.nix
index 17cee52a64e0..c32fd24fe477 100644
--- a/pkgs/applications/emulators/tinyemu/default.nix
+++ b/pkgs/applications/emulators/tinyemu/default.nix
@@ -1,23 +1,41 @@
-{ lib, stdenv, fetchurl, openssl, curl, SDL }:
+{ lib
+, stdenv
+, fetchurl
+, SDL
+, curl
+, openssl
+}:
 
 stdenv.mkDerivation rec {
   pname = "tinyemu";
-  version = "2018-09-23";
+  version = "2019-12-21";
+
   src = fetchurl {
     url = "https://bellard.org/tinyemu/${pname}-${version}.tar.gz";
-    sha256 = "0d6payyqf4lpvmmzvlpq1i8wpbg4sf3h6llsw0xnqdgq3m9dan4v";
+    hash = "sha256-voNR8hIYGbMXL87c5csYJvoSyH2ht+2Y8mnT6AKgVVU=";
   };
-  buildInputs = [ openssl curl SDL ];
+
+  buildInputs = [
+    SDL
+    curl
+    openssl
+  ];
+
   makeFlags = [ "DESTDIR=$(out)" "bindir=/bin" ];
+
   preInstall = ''
     mkdir -p "$out/bin"
   '';
-  meta = {
+
+  meta = with lib; {
     homepage = "https://bellard.org/tinyemu/";
     description = "A system emulator for the RISC-V and x86 architectures";
-    longDescription = "TinyEMU is a system emulator for the RISC-V and x86 architectures. Its purpose is to be small and simple while being complete.";
-    license = with lib.licenses; [ mit bsd2 ];
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ jhhuh ];
+    longDescription = ''
+      TinyEMU is a system emulator for the RISC-V and x86 architectures. Its
+      purpose is to be small and simple while being complete.
+    '';
+    license = with licenses; [ mit bsd2 ];
+    maintainers = with maintainers; [ jhhuh AndersonTorres ];
+    platforms = platforms.linux;
   };
 }
