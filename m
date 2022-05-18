From: "Lee Jong Hoon" <plumpmath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/33] Update default.nix
Date: Wed, 18 May 2022 03:20:42 +0000
Message-ID: <173452.patch.53a49fc86cd8@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452/commits/53a49fc86cd8e1def088b35cc8ef8b5a731fb49b
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/clojure/nbb/default.nix         | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/interpreters/clojure/nbb/default.nix b/pkgs/development/interpreters/clojure/nbb/default.nix
index 9e06c563a9d3..90474ac11f67 100644
--- a/pkgs/development/interpreters/clojure/nbb/default.nix
+++ b/pkgs/development/interpreters/clojure/nbb/default.nix
@@ -28,21 +28,15 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ makeWrapper ];
 
   buildInputs = [ babashka cacert git jdk nodejs clojure ];
-
-  configurePhase = ''
-    runHook preConfigure
-
-    mkdir -p .m2
-    substituteInPlace deps.edn --replace ':paths' ':mvn/local-repo "./.m2" :paths'
-    substituteInPlace bb.edn --replace ':paths' ':mvn/local-repo "./.m2" :paths'
-
-    runHook postConfigure
-  '';
-
+  GIT_SSL_CAINFO="${cacert}/etc/ssl/certs/ca-bundle.crt";
+  SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt";
   buildPhase = ''
     runHook preBuild
     export GIT_SSL_CAINFO="${cacert}/etc/ssl/certs/ca-bundle.crt"
     export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
+    mkdir -p .m2
+    substituteInPlace deps.edn --replace ':paths' ':mvn/local-repo "./.m2" :paths'
+    substituteInPlace bb.edn --replace ':paths' ':mvn/local-repo "./.m2" :paths'
     export DEPS_CLJ_TOOLS_DIR=${clojure}
     export DEPS_CLJ_TOOLS_VERSION=${clojure.version}
     mkdir .cpcache .gitlibs
