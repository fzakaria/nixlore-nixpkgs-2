From: "Lee Jong Hoon" <plumpmath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/33] add GIT_SSL_CAINFO SSL_CERT_FILE
Date: Wed, 18 May 2022 03:20:40 +0000
Message-ID: <173452.patch.704ef6094725@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452/commits/704ef60947256b749490458ec3eb62b726003634
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add GIT_SSL_CAINFO SSL_CERT_FILE
---
 pkgs/development/interpreters/clojure/nbb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/clojure/nbb/default.nix b/pkgs/development/interpreters/clojure/nbb/default.nix
index b9427fad4c81..808acc2f63f5 100644
--- a/pkgs/development/interpreters/clojure/nbb/default.nix
+++ b/pkgs/development/interpreters/clojure/nbb/default.nix
@@ -40,8 +40,9 @@ stdenv.mkDerivation rec {
   '';
 
   buildPhase = ''
-    runHook preBuild
-
+    runHook preBuild    
+    export GIT_SSL_CAINFO="${cacert}/etc/ssl/certs/ca-bundle.crt"
+    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
     export DEPS_CLJ_TOOLS_DIR=${clojure}
     export DEPS_CLJ_TOOLS_VERSION=${clojure.version}
     mkdir .cpcache .gitlibs
@@ -71,7 +72,6 @@ stdenv.mkDerivation rec {
   installCheckPhase = ''
     [ $($out/bin/nbb -e '(+ 1 2)') = '3' ]
   '';
-  SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
 
   enableParallelBuilding = true;
 
