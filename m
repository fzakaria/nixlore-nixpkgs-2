From: "Et7f3" <cadeaudeelie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.rpm: Add pythonImportsCheckHook
Date: Thu, 20 Apr 2023 20:38:16 +0000
Message-ID: <227334.patch.214150b86c79@nixpkgs.nixlore.dev>
In-Reply-To: <227334@nixpkgs.nixlore.dev>
References: <227334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227334/commits/214150b86c79eadee2447158ed9d0c87841de6ae
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/rpm/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
index 7cb1dd91c26a..af2458616279 100644
--- a/pkgs/tools/package-management/rpm/default.nix
+++ b/pkgs/tools/package-management/rpm/default.nix
@@ -19,6 +19,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook pkg-config ];
   buildInputs = [ cpio zlib zstd bzip2 file libarchive libgcrypt nspr nss db xz python lua sqlite ]
                 ++ lib.optional stdenv.cc.isClang llvmPackages.openmp
+                ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
+                  python.pkgs.pythonImportsCheckHook
+                ]
                 ++ lib.optional stdenv.isLinux libcap;
 
   # rpm/rpmlib.h includes popt.h, and then the pkg-config file mentions these as linkage requirements
@@ -66,6 +69,10 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  pythonImportsCheck = [
+    "rpm"
+  ];
+
   meta = with lib; {
     homepage = "https://www.rpm.org/";
     license = with licenses; [ gpl2Plus lgpl21Plus ];
