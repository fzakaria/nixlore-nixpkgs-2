From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wownero: 0.8.0.1 -> 0.10.1.0
Date: Mon, 13 Dec 2021 15:12:51 +0000
Message-ID: <150549.patch.4b6a29e3840c@nixpkgs.nixlore.dev>
In-Reply-To: <150549@nixpkgs.nixlore.dev>
References: <150549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150549/commits/4b6a29e3840cc3354d9bf19d75fc160b31b44a6f
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/wownero/default.nix           | 22 +++++++++----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/blockchains/wownero/default.nix b/pkgs/applications/blockchains/wownero/default.nix
index bc020de8be49..89fd098f24a2 100644
--- a/pkgs/applications/blockchains/wownero/default.nix
+++ b/pkgs/applications/blockchains/wownero/default.nix
@@ -1,38 +1,36 @@
 { lib, stdenv, fetchgit, cmake, boost, miniupnpc_2, openssl, unbound
-, readline, libsodium, rapidjson, fetchurl
+, readline, libsodium, rapidjson, zmqpp
 }:
-
 with lib;
 
 let
-  randomwowVersion = "1.1.7";
-  randomwow = fetchurl {
-    url = "https://github.com/wownero/RandomWOW/archive/${randomwowVersion}.tar.gz";
-    sha256 = "1xp76zf01hnhnk6rjvqjav9n9pnvxzxlzqa5rc574d1c2qczfy3q";
+  randomwowVersion = "1.1.9";
+  randomwow = fetchgit  {
+    url = "https://git.wownero.com/wownero/RandomWOW.git";
+    rev = randomwowVersion;
+    sha256 = "sha256-/TnT+3Rkf+pl4FeXqLbzIuLRvLNohVzcXc+xYaRZqKg=";
   };
 in
-
 stdenv.mkDerivation rec {
   pname = "wownero";
-  version = "0.8.0.1";
+  version = "0.10.1.0";
 
   src = fetchgit {
     url = "https://git.wownero.com/wownero/wownero.git";
     rev = "v${version}";
-    sha256 = "15443xv6q1nw4627ajk6k4ghhahvh82lb4gyb8nvq753p2v838g3";
+    sha256 = "sha256-DhyvGsA5qz/JmFfWQsZeiTpjK1O2t+1Y133DbGcO99w=";
     fetchSubmodules = false;
   };
 
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
-    boost miniupnpc_2 openssl unbound rapidjson readline libsodium
+    boost miniupnpc_2 openssl unbound rapidjson readline libsodium zmqpp
   ];
 
   postUnpack = ''
     rm -r $sourceRoot/external/RandomWOW
-    unpackFile ${randomwow}
-    mv RandomWOW-${randomwowVersion} $sourceRoot/external/RandomWOW
+    cp -r ${randomwow} $sourceRoot/external/RandomWOW
   '';
 
   cmakeFlags = [
