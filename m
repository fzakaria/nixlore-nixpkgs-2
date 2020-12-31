From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Apply suggestions from code review
Date: Thu, 31 Dec 2020 13:23:06 +0000
Message-ID: <108046.patch.11db7a7f6db7@nixpkgs.nixlore.dev>
In-Reply-To: <108046@nixpkgs.nixlore.dev>
References: <108046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108046/commits/11db7a7f6db7bab76018aad8ab8f356a4abccfd1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openldap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
index 9ca2ba7f2667..44a0e017a2ab 100644
--- a/pkgs/development/libraries/openldap/default.nix
+++ b/pkgs/development/libraries/openldap/default.nix
@@ -62,10 +62,10 @@ stdenv.mkDerivation rec {
   #    is in Nixpkgs patchelf.
   # 2. Fixup broken libtool for openssl and cyrus_sasl (if it is not disabled)
   preFixup = ''
-    rm -r "$out/var"
+    rm -r $out/var
     rm -r libraries/*/.libs
     rm -r contrib/slapd-modules/passwd/*/.libs
-    for f in "$out/lib/libldap.la" "$out/lib/libldap_r.la"; do
+    for f in $out/lib/libldap.la $out/lib/libldap_r.la; do
       substituteInPlace "$f" --replace '-lssl' '-L${openssl.out}/lib -lssl'
   '' + lib.optionalString withCyrusSasl ''
       substituteInPlace "$f" --replace '-lsasl2' '-L${cyrus_sasl.out}/lib -lsasl2'
