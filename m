From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxslt: fix cryptoSupport
Date: Tue, 11 Jul 2023 20:41:55 +0000
Message-ID: <242920.patch.b68733f8933d@nixpkgs.nixlore.dev>
In-Reply-To: <242920@nixpkgs.nixlore.dev>
References: <242920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242920/commits/b68733f8933db91041cf7437f69612d22d178d65
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxslt/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libxslt/default.nix b/pkgs/development/libraries/libxslt/default.nix
index 1938c523006b..fd09ef0480d2 100644
--- a/pkgs/development/libraries/libxslt/default.nix
+++ b/pkgs/development/libraries/libxslt/default.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
+  ] ++ lib.optionals cryptoSupport [
+    libgcrypt
   ];
 
   buildInputs = [
@@ -42,8 +44,6 @@ stdenv.mkDerivation rec {
     libxml2.py
     python
     ncurses
-  ] ++ lib.optionals cryptoSupport [
-    libgcrypt
   ];
 
   propagatedBuildInputs = [
@@ -58,6 +58,10 @@ stdenv.mkDerivation rec {
     (lib.optionalString pythonSupport "PYTHON=${python.pythonOnBuildForHost.interpreter}")
   ] ++ lib.optionals (!cryptoSupport) [
     "--without-crypto"
+  ] ++ lib.optionals cryptoSupport [
+    # not ideal to use -config scripts but it's not possible switch it to pkg-config
+    # binaries in dev have a for build shebang
+    "LIBGCRYPT_CONFIG=${lib.getExe' (lib.getDev libgcrypt) "libgcrypt-config"}"
   ];
 
   enableParallelBuilding = true;
