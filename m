From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fastddsgen: 2.1.3 -> 2.2.0
Date: Fri, 12 Aug 2022 19:39:05 +0000
Message-ID: <186326.patch.4cd2c37e186c@nixpkgs.nixlore.dev>
In-Reply-To: <186326@nixpkgs.nixlore.dev>
References: <186326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186326/commits/4cd2c37e186c43075bb4558ac763330e1d85de73
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/fastddsgen/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/fastddsgen/default.nix b/pkgs/development/tools/fastddsgen/default.nix
index d31ceff488fb..a70c0244535a 100644
--- a/pkgs/development/tools/fastddsgen/default.nix
+++ b/pkgs/development/tools/fastddsgen/default.nix
@@ -1,28 +1,28 @@
-{ lib, stdenv, runtimeShell, writeText, fetchFromGitHub, gradle_6, openjdk8, git, perl, cmake }:
+{ lib, stdenv, runtimeShell, writeText, fetchFromGitHub, gradle, openjdk8, git, perl, cmake }:
 let
   pname = "fastddsgen";
-  version = "2.1.3";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "eProsima";
     repo = "Fast-DDS-Gen";
     rev = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-2+zhjdx29T44W7MO5/UDQqjnxb+gdOMf/iS9mmdQHPI=";
+    hash = "sha256-P0Fj8znhky8mTebnoNyojKDdnDowQaGXpX5L0CHcEeU=";
   };
 
   # fake build to pre-download deps into fixed-output derivation
   deps = stdenv.mkDerivation {
     pname = "${pname}-deps";
     inherit src version;
-    nativeBuildInputs = [ gradle_6 openjdk8 perl ];
+    nativeBuildInputs = [ gradle openjdk8 perl ];
 
     buildPhase = ''
       export GRADLE_USER_HOME=$(mktemp -d);
       gradle --no-daemon -x submodulesUpdate assemble
     '';
 
-    # perl code mavenizes pathes (com.squareup.okio/okio/1.13.0/a9283170b7305c8d92d25aff02a6ab7e45d06cbe/okio-1.13.0.jar -> com/squareup/okio/okio/1.13.0/okio-1.13.0.jar)
+    # perl code mavenizes paths (com.squareup.okio/okio/1.13.0/a9283170b7305c8d92d25aff02a6ab7e45d06cbe/okio-1.13.0.jar -> com/squareup/okio/okio/1.13.0/okio-1.13.0.jar)
     installPhase = ''
       find $GRADLE_USER_HOME/caches/modules-2 -type f -regex '.*\.\(jar\|pom\)' \
         | perl -pe 's#(.*/([^/]+)/([^/]+)/([^/]+)/[0-9a-f]{30,40}/([^/\s]+))$# ($x = $2) =~ tr|\.|/|; "install -Dm444 $1 \$out/$x/$3/$4/$5" #e' \
@@ -33,13 +33,13 @@ let
 
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
-    outputHash = "sha256-NcqfODP8QZISSfllap8vIGfGHfzT+wGxRsJvl7OZHcE=";
+    outputHash = "sha256-wnnoyaO1QndAYrqmYu1fO6OJrP1NQs8IX4uh37dVntY=";
   };
 in
 stdenv.mkDerivation {
   inherit pname src version;
 
-  nativeBuildInputs = [ gradle_6 openjdk8 ];
+  nativeBuildInputs = [ gradle openjdk8 ];
 
   # use our offline deps
   postPatch = ''
@@ -50,7 +50,7 @@ stdenv.mkDerivation {
       }\
     }' thirdparty/idl-parser/settings.gradle
     sed -ie "s#mavenCentral()#maven { url '${deps}' }#g" build.gradle
-    sed -ie "s#mavenCentral()#maven { url '${deps}' }#g" thirdparty/idl-parser/idl.gradle
+    sed -ie "s#mavenCentral()#maven { url '${deps}' }#g" thirdparty/idl-parser/build.gradle
   '';
 
   buildPhase = ''
