From: "Lee Jong Hoon" <plumpmath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/33] change jdk to graalvm11-ce
Date: Wed, 18 May 2022 03:20:43 +0000
Message-ID: <173452.patch.36ba3a8975eb@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452/commits/36ba3a8975eb2f15d31500a3a458c74de2cbb8e3
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

change jdk to graalvm11-ce
---
 pkgs/development/interpreters/clojure/nbb/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/clojure/nbb/default.nix b/pkgs/development/interpreters/clojure/nbb/default.nix
index 90474ac11f67..94b063e059cf 100644
--- a/pkgs/development/interpreters/clojure/nbb/default.nix
+++ b/pkgs/development/interpreters/clojure/nbb/default.nix
@@ -5,7 +5,7 @@
 , cacert
 , clojure
 , git
-, jdk
+, graalvm11-ce
 , nbb
 , nodejs
 , fetchMavenArtifact
@@ -27,11 +27,12 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  buildInputs = [ babashka cacert git jdk nodejs clojure ];
+  buildInputs = [ babashka cacert git graalvm11-ce nodejs clojure ];
   GIT_SSL_CAINFO="${cacert}/etc/ssl/certs/ca-bundle.crt";
   SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt";
   buildPhase = ''
     runHook preBuild
+    export JAVA_HOME="${graalvm11-ce}"
     export GIT_SSL_CAINFO="${cacert}/etc/ssl/certs/ca-bundle.crt"
     export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
     mkdir -p .m2
