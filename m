From: "fuwa" <fuwa25519@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wownero: 0.8.0.1 -> 0.9.2.2
Date: Sun, 28 Mar 2021 07:28:08 +0000
Message-ID: <117868.patch.b2bfb1f6326e@nixpkgs.nixlore.dev>
In-Reply-To: <117868@nixpkgs.nixlore.dev>
References: <117868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117868/commits/b2bfb1f6326ee2aef6035d931228a5490c419853
X-GitHub-Login: fuwa25519
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/wownero.nix | 24 +++++------------------
 1 file changed, 5 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/blockchains/wownero.nix b/pkgs/applications/blockchains/wownero.nix
index bc020de8be49..96880db35d28 100644
--- a/pkgs/applications/blockchains/wownero.nix
+++ b/pkgs/applications/blockchains/wownero.nix
@@ -1,40 +1,26 @@
 { lib, stdenv, fetchgit, cmake, boost, miniupnpc_2, openssl, unbound
-, readline, libsodium, rapidjson, fetchurl
+, readline, libsodium, rapidjson, fetchurl, zeromq
 }:
 
 with lib;
 
-let
-  randomwowVersion = "1.1.7";
-  randomwow = fetchurl {
-    url = "https://github.com/wownero/RandomWOW/archive/${randomwowVersion}.tar.gz";
-    sha256 = "1xp76zf01hnhnk6rjvqjav9n9pnvxzxlzqa5rc574d1c2qczfy3q";
-  };
-in
-
 stdenv.mkDerivation rec {
   pname = "wownero";
-  version = "0.8.0.1";
+  version = "0.9.2.2";
 
   src = fetchgit {
     url = "https://git.wownero.com/wownero/wownero.git";
     rev = "v${version}";
-    sha256 = "15443xv6q1nw4627ajk6k4ghhahvh82lb4gyb8nvq753p2v838g3";
-    fetchSubmodules = false;
+    sha256 = "055hiz8xjkh6v5cx5igwahkzk8cp8z014aw7hl5q8vbpmhv9jfjf";
+    fetchSubmodules = true;
   };
 
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
-    boost miniupnpc_2 openssl unbound rapidjson readline libsodium
+    boost miniupnpc_2 openssl unbound rapidjson readline libsodium zeromq
   ];
 
-  postUnpack = ''
-    rm -r $sourceRoot/external/RandomWOW
-    unpackFile ${randomwow}
-    mv RandomWOW-${randomwowVersion} $sourceRoot/external/RandomWOW
-  '';
-
   cmakeFlags = [
     "-DReadline_ROOT_DIR=${readline.dev}"
     "-DMANUAL_SUBMODULES=ON"
