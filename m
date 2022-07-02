From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] a52dec: workaround buils failure on darwin on -fno-common toolchains
Date: Sat, 02 Jul 2022 16:44:03 +0000
Message-ID: <179926.patch.9ac3aa64528a@nixpkgs.nixlore.dev>
In-Reply-To: <179926@nixpkgs.nixlore.dev>
References: <179926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179926/commits/9ac3aa64528ae2962a31805ee720128af6c256de
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change build fails on darwin using usptream clang-11 as:

    duplicate symbol '___sputc' in:
        a52dec.o
        ../libao/libao.a(audio_out_peak.o)
---
 pkgs/development/libraries/a52dec/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/libraries/a52dec/default.nix b/pkgs/development/libraries/a52dec/default.nix
index 921e90e3025a..4ad469d5dd60 100644
--- a/pkgs/development/libraries/a52dec/default.nix
+++ b/pkgs/development/libraries/a52dec/default.nix
@@ -11,6 +11,17 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--enable-shared"
+
+    # Workaround a52dec's configure bug: when 'inline' keyword is supported
+    # (ac_cv_c_inline=inline detection) it gets substituted to __attribute__((alwaus_inline))
+    # and effectively removes 'inline' keyword. That causes build failures on darwin
+    # when function is present in multiple translation units:
+    #   https://hydra.nixos.org/build/181576456
+    # By setting 'ac_cv_c_inline=yes' we both keep 'inline' keyword and
+    # don't substitute it for _attribute__(()) annotation.
+
+    # Check it fails first:
+    # "ac_cv_c_inline=yes"
   ];
 
   makeFlags = [
