From: "Lee Jong Hoon" <plumpmath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/33] change DEPS_CLJ_TOOLS_DIR
Date: Wed, 18 May 2022 03:20:44 +0000
Message-ID: <173452.patch.5c1df669ba7e@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452/commits/5c1df669ba7e854dca974dcbade185e705a3a1a6
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

change DEPS_CLJ_TOOLS_DIR
---
 pkgs/development/interpreters/clojure/nbb/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/clojure/nbb/default.nix b/pkgs/development/interpreters/clojure/nbb/default.nix
index 94b063e059cf..1a887448ef06 100644
--- a/pkgs/development/interpreters/clojure/nbb/default.nix
+++ b/pkgs/development/interpreters/clojure/nbb/default.nix
@@ -24,6 +24,11 @@ stdenv.mkDerivation rec {
     rev = "v${version}";
     sha256 = "sha256-OCcX3WcbhllQJFlr6lM46H0194JYuhOljdmuc3TG6WA=";
   };
+  clj-version = "1.11.1.1113";
+  clj-src = fetchurl {
+    url = "https://download.clojure.org/install/clojure-tools-${clj-version}.tar.gz";
+    sha256 = "sha256-DJVKVqBx8zueA5+KuQX4NypaYBoNFKMuDM8jDqdgaiI=";
+  };
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -38,8 +43,9 @@ stdenv.mkDerivation rec {
     mkdir -p .m2
     substituteInPlace deps.edn --replace ':paths' ':mvn/local-repo "./.m2" :paths'
     substituteInPlace bb.edn --replace ':paths' ':mvn/local-repo "./.m2" :paths'
-    export DEPS_CLJ_TOOLS_DIR=${clojure}
-    export DEPS_CLJ_TOOLS_VERSION=${clojure.version}
+    tar -xzvf ${clj-src} -C $(pwd)
+    export DEPS_CLJ_TOOLS_DIR="$(pwd)/clojure-tools"
+    export DEPS_CLJ_TOOLS_VERSION=${clj-version}
     mkdir .cpcache .gitlibs
     export GITLIBS=.gitlibs
     export CLJ_CACHE=.cpcache
