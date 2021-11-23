From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] p11-kit: fix static build
Date: Tue, 23 Nov 2021 18:52:25 +0000
Message-ID: <147171.patch.6fd114667d37@nixpkgs.nixlore.dev>
In-Reply-To: <147171@nixpkgs.nixlore.dev>
References: <147171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147171/commits/6fd114667d37ca9e4b8b951c21827234dbdd6f21
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/p11-kit/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix
index fb762f44a75c..e0cc1b421a8b 100644
--- a/pkgs/development/libraries/p11-kit/default.nix
+++ b/pkgs/development/libraries/p11-kit/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, fetchFromGitHub, meson, ninja, pkg-config, which
-, gettext, libffi, libiconv, libtasn1, bash-completion
+, gettext, libffi, libiconv, libtasn1, bash-completion, mesonShlibsToStaticHook
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (rec {
   pname = "p11-kit";
   version = "0.24.0";
 
@@ -21,7 +21,8 @@ stdenv.mkDerivation rec {
   # at the same time, libtasn1 in buildInputs provides the libasn1 library
   # to link against for the target platform.
   # hence, libtasn1 is required in both native and build inputs.
-  nativeBuildInputs = [ meson ninja pkg-config which libtasn1 ];
+  nativeBuildInputs = [ meson ninja pkg-config which libtasn1 gettext ] ++
+    lib.optional (stdenv.hostPlatform.isStatic) [ mesonShlibsToStaticHook ];
   buildInputs = [ gettext libffi libiconv libtasn1 ];
   propagatedBuildInputs = [ bash-completion ];
 
@@ -58,4 +59,8 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     license = licenses.bsd3;
   };
-}
+} // lib.optionalAttrs stdenv.hostPlatform.isStatic {
+  postPatch = ''
+    sed -i '/install_data(pkcs11_conf_example/,+1d' p11-kit/meson.build
+  '';
+})
