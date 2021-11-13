From: "zseri" <zseri.devel@ytrizja.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] checksec: add gnused /bin/sed to wrap path
Date: Sat, 13 Nov 2021 16:49:47 +0000
Message-ID: <145773.patch.902445cb99ed@nixpkgs.nixlore.dev>
In-Reply-To: <145773@nixpkgs.nixlore.dev>
References: <145773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145773/commits/902445cb99eddd27e3acff211a4a6d9b835f0e7f
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/checksec/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/checksec/default.nix b/pkgs/os-specific/linux/checksec/default.nix
index 97f228410af4..7db46c6ff529 100644
--- a/pkgs/os-specific/linux/checksec/default.nix
+++ b/pkgs/os-specific/linux/checksec/default.nix
@@ -7,6 +7,7 @@
 , file
 , findutils
 , glibc
+, gnused
 , openssl
 , sysctl
 }:
@@ -31,6 +32,7 @@ stdenv.mkDerivation rec {
         binutils-unwrapped
         findutils
         file
+        gnused
         openssl
         sysctl
       ];
@@ -38,10 +40,11 @@ stdenv.mkDerivation rec {
     ''
       mkdir -p $out/bin
       install checksec $out/bin
-      substituteInPlace $out/bin/checksec --replace /lib/libc.so.6 ${glibc.out}/lib/libc.so.6
-      substituteInPlace $out/bin/checksec --replace "/usr/bin/id -" "${coreutils}/bin/id -"
-      wrapProgram $out/bin/checksec \
-        --prefix PATH : ${path}
+      substituteInPlace $out/bin/checksec \
+        --replace /lib/libc.so.6 ${glibc.out}/lib/libc.so.6 \
+        --replace "/usr/bin/id -" "${coreutils}/bin/id -" \
+        --replace " /bin/sed " " ${gnused}/bin/sed "
+      wrapProgram $out/bin/checksec --prefix PATH : ${path}
     '';
 
   meta = with lib; {
