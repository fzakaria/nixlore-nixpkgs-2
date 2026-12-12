From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] frr: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 23:03:48 +0000
Message-ID: <601580.patch.dc8f3d952688@nixpkgs.nixlore.dev>
In-Reply-To: <601580@nixpkgs.nixlore.dev>
References: <601580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601580/commits/dc8f3d952688dc003cfe80d6b7ff34d10e33faa4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frr/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/fr/frr/package.nix b/pkgs/by-name/fr/frr/package.nix
index c5e64dac6e5f..7c2bd169c0a8 100644
--- a/pkgs/by-name/fr/frr/package.nix
+++ b/pkgs/by-name/fr/frr/package.nix
@@ -17,9 +17,11 @@
   which,
 
   # runtime
+  bashNonInteractive,
   c-ares,
   json_c,
   libcap,
+  libxcrypt,
   elfutils,
   libunwind,
   libyang,
@@ -107,6 +109,9 @@ stdenv.mkDerivation (finalAttrs: {
   # compilation errors.
   env.CXXFLAGS = "-std=gnu++23";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     bison
@@ -122,9 +127,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of frr, frrinit.sh and others
     c-ares
     json_c
     libunwind
+    libxcrypt # Otherwise configure falls back to DES_crypt from OpenSSL
     libyang
     openssl
     pam
