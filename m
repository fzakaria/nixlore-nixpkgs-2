From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unbound: add withRedis
Date: Sat, 16 Oct 2021 01:21:21 +0000
Message-ID: <141828.patch.fb1cde8594f2@nixpkgs.nixlore.dev>
In-Reply-To: <141828@nixpkgs.nixlore.dev>
References: <141828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141828/commits/fb1cde8594f27ab525398a46eedb352ed271557c
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/unbound/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
index a24ac1f38888..4349ef0e6894 100644
--- a/pkgs/tools/networking/unbound/default.nix
+++ b/pkgs/tools/networking/unbound/default.nix
@@ -20,8 +20,9 @@
 , withSystemd ? false
 , systemd ? null
   # optionally support DNS-over-HTTPS as a server
-, withDoH ? false
-, libnghttp2
+, withDoH ? false, libnghttp2
+  # optionally enable the redis backend to cachedb
+, withRedis ? false, hiredis
 }:
 
 stdenv.mkDerivation rec {
@@ -39,7 +40,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ openssl nettle expat libevent ]
     ++ lib.optionals withSystemd [ pkg-config systemd ]
-    ++ lib.optionals withDoH [ libnghttp2 ];
+    ++ lib.optionals withDoH [ libnghttp2 ]
+    ++ lib.optionals withRedis [ hiredis ];
 
   configureFlags = [
     "--with-ssl=${openssl.dev}"
@@ -57,6 +59,9 @@ stdenv.mkDerivation rec {
     "--enable-systemd"
   ] ++ lib.optionals withDoH [
     "--with-libnghttp2=${libnghttp2.dev}"
+  ] ++ lib.optionals withRedis [
+    "--enable-cachedb"
+    "--with-libhiredis=${hiredis}"
   ];
 
   # Remove references to compile-time dependencies that are included in the configure flags
