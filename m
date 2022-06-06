From: "Asad Mehmood" <asad78611@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bintools-wrapper: Search by file name rather than prefix
Date: Mon, 06 Jun 2022 11:40:16 +0000
Message-ID: <176542.patch.916da5633910@nixpkgs.nixlore.dev>
In-Reply-To: <176542@nixpkgs.nixlore.dev>
References: <176542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176542/commits/916da5633910841a7684d6caebb426ebdb13dc4d
X-GitHub-Login: mehmooda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On mingwW64, xvidcore is not lib prefixed and is now added to NIX_LDFLAGS for
dependent derivations
---
 pkgs/build-support/bintools-wrapper/setup-hook.sh | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/setup-hook.sh b/pkgs/build-support/bintools-wrapper/setup-hook.sh
index 7e9547b96c25..aa1c83b39455 100644
--- a/pkgs/build-support/bintools-wrapper/setup-hook.sh
+++ b/pkgs/build-support/bintools-wrapper/setup-hook.sh
@@ -22,8 +22,10 @@ bintoolsWrapper_addLDVars () {
         # Python and Haskell packages often only have directories like $out/lib/ghc-8.4.3/ or
         # $out/lib/python3.6/, so having them in LDFLAGS just makes the linker search unnecessary
         # directories and bloats the size of the environment variable space.
-        local -a glob=( $1/lib/lib* )
-        if [ "${#glob[*]}" -gt 0 ]; then
+        local -a glob1=( $1/lib/*.so )
+        local -a glob2=( $1/lib/*.a )
+        local -a glob3=( $1/lib/*.dylib )
+        if [ "${#glob1[*]}" -gt 0 ] || [ "${#glob2[*]}" -gt 0 ] || [ "${#glob3[*]}" -gt 0 ]; then
             export NIX_LDFLAGS${role_post}+=" -L$1/lib"
         fi
     fi
