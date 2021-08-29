From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/37] p11-kit: fix static build
Date: Sun, 29 Aug 2021 17:59:31 +0000
Message-ID: <136107.patch.0e4f5be012a2@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107/commits/0e4f5be012a2be656a69738ef41264a4ccf43855
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/p11-kit/default.nix | 5 +++--
 pkgs/top-level/static.nix                      | 6 ++++++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix
index fb762f44a75c..f85298a2b6e9 100644
--- a/pkgs/development/libraries/p11-kit/default.nix
+++ b/pkgs/development/libraries/p11-kit/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, meson, ninja, pkg-config, which
-, gettext, libffi, libiconv, libtasn1, bash-completion
+, gettext, libffi, libiconv, libtasn1, bash-completion, mesonShlibsToStaticHook
 }:
 
 stdenv.mkDerivation rec {
@@ -21,7 +21,8 @@ stdenv.mkDerivation rec {
   # at the same time, libtasn1 in buildInputs provides the libasn1 library
   # to link against for the target platform.
   # hence, libtasn1 is required in both native and build inputs.
-  nativeBuildInputs = [ meson ninja pkg-config which libtasn1 ];
+  nativeBuildInputs = [ meson ninja pkg-config which libtasn1 ] ++
+    lib.optional (stdenv.hostPlatform.isStatic) [ mesonShlibsToStaticHook ];
   buildInputs = [ gettext libffi libiconv libtasn1 ];
   propagatedBuildInputs = [ bash-completion ];
 
diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 73d8d9e53032..65891fd1a48c 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -97,6 +97,12 @@ in {
     if set ? overrideScope' then set.overrideScope' ocamlStaticAdapter else set
   ) super.ocaml-ng;
 
+  p11-kit = super.p11-kit.overrideAttrs (old: {
+    postPatch = (old.postPatch or "") + ''
+      sed -i '/install_data(pkcs11_conf_example/,+1d' p11-kit/meson.build
+    '';
+  });
+
   perl = super.perl.override {
     # Don’t use new stdenv zlib because
     # it doesn’t like the --disable-shared flag
