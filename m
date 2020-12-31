From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openldap: fix build if openssl or cyrus_sasl are overridden to null
Date: Thu, 31 Dec 2020 13:23:03 +0000
Message-ID: <108046.patch.2cd654cd58df@nixpkgs.nixlore.dev>
In-Reply-To: <108046@nixpkgs.nixlore.dev>
References: <108046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108046/commits/2cd654cd58df2830a9c5d06f7537f9d3a48b95d3
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that compiling without openssl is only a theoretical possibility
since we have no alternative crypto backends supported by the package.
---
 pkgs/development/libraries/openldap/default.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
index a71b2a61910e..91eddd294329 100644
--- a/pkgs/development/libraries/openldap/default.nix
+++ b/pkgs/development/libraries/openldap/default.nix
@@ -54,19 +54,24 @@ stdenv.mkDerivation rec {
     "moduledir=$(out)/lib/modules"
   ];
 
-  # 1. Fixup broken libtool
-  # 2. Libraries left in the build location confuse `patchelf --shrink-rpath`
+  # 1. Libraries left in the build location confuse `patchelf --shrink-rpath`
   #    Delete these to let patchelf discover the right path instead.
   #    FIXME: that one can be removed when https://github.com/NixOS/patchelf/pull/98
   #    is in Nixpkgs patchelf.
+  # 2. Fixup broken libtool for openssl and cyrus_sasl respectly if they are not
+  #    overridden to be null.
   preFixup = ''
-    sed -e 's,-lsasl2,-L${cyrus_sasl.out}/lib -lsasl2,' \
-        -e 's,-lssl,-L${openssl.out}/lib -lssl,' \
-        -i $out/lib/libldap.la -i $out/lib/libldap_r.la
-
     rm -rf $out/var
     rm -r libraries/*/.libs
     rm -r contrib/slapd-modules/passwd/*/.libs
+
+    for f in $out/lib/libldap.la $out/lib/libldap_r.la; do
+  '' + stdenv.lib.optionalString (cyrus_sasl != null) ''
+      substituteInPlace $f --replace '-lsasl2' '-L${cyrus_sasl.out}/lib -lsasl2'
+  '' + stdenv.lib.optionalString (openssl != null) ''
+      substituteInPlace $f --replace '-lssl' '-L${openssl.out}/lib -lssl'
+  '' + ''
+    done
   '';
 
   postInstall = ''
