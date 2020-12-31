From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openldap: minor cleanups
Date: Thu, 31 Dec 2020 13:23:05 +0000
Message-ID: <108046.patch.2b07ebfdcbf5@nixpkgs.nixlore.dev>
In-Reply-To: <108046@nixpkgs.nixlore.dev>
References: <108046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108046/commits/2b07ebfdcbf5ef4042f88db3e9c2b02275d3dccd
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Quote some shell arguments
* Make rm fail if openldap ever ceases to install var to $out
---
 pkgs/development/libraries/openldap/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
index ef928b26a7cd..9ca2ba7f2667 100644
--- a/pkgs/development/libraries/openldap/default.nix
+++ b/pkgs/development/libraries/openldap/default.nix
@@ -62,13 +62,13 @@ stdenv.mkDerivation rec {
   #    is in Nixpkgs patchelf.
   # 2. Fixup broken libtool for openssl and cyrus_sasl (if it is not disabled)
   preFixup = ''
-    rm -rf $out/var
+    rm -r "$out/var"
     rm -r libraries/*/.libs
     rm -r contrib/slapd-modules/passwd/*/.libs
-    for f in $out/lib/libldap.la $out/lib/libldap_r.la; do
-      substituteInPlace $f --replace '-lssl' '-L${openssl.out}/lib -lssl'
+    for f in "$out/lib/libldap.la" "$out/lib/libldap_r.la"; do
+      substituteInPlace "$f" --replace '-lssl' '-L${openssl.out}/lib -lssl'
   '' + lib.optionalString withCyrusSasl ''
-      substituteInPlace $f --replace '-lsasl2' '-L${cyrus_sasl.out}/lib -lsasl2'
+      substituteInPlace "$f" --replace '-lsasl2' '-L${cyrus_sasl.out}/lib -lsasl2'
   '' + ''
     done
   '';
