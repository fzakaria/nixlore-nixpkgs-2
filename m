From: "Mikaela Allan" <me@mikaela.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dub: 1.14.0 -> 1.22.0
Date: Wed, 02 Sep 2020 19:42:42 +0000
Message-ID: <96969.patch.81e09837ec28@nixpkgs.nixlore.dev>
In-Reply-To: <96969@nixpkgs.nixlore.dev>
References: <96969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96969/commits/81e09837ec286fa5037b537d1496ecbd2c291c6e
X-GitHub-Login: mklca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stop relying on deprecated `build.sh` script

remove tests that rely on network access or local maven
---
 .../tools/build-managers/dub/default.nix          | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/build-managers/dub/default.nix b/pkgs/development/tools/build-managers/dub/default.nix
index 44c91e936097..007be35b2242 100644
--- a/pkgs/development/tools/build-managers/dub/default.nix
+++ b/pkgs/development/tools/build-managers/dub/default.nix
@@ -1,8 +1,8 @@
-{ stdenv, fetchFromGitHub, curl, dmd, libevent, rsync }:
+{ stdenv, fetchFromGitHub, curl, dmd, rdmd, libevent, rsync }:
 
 stdenv.mkDerivation rec {
   pname = "dub";
-  version = "1.14.0";
+  version = "1.22.0";
 
   enableParallelBuilding = true;
 
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     owner = "dlang";
     repo = "dub";
     rev = "v${version}";
-    sha256 = "070kfkyrkr98y1hbhcf85842c0x7l95w1ambrkdgajpb6kcmpf84";
+    sha256 = "1d6fmk0zkyc6183706fvrf58hv5ly9pc7gdaq2l4kiz4gnfh7h5x";
   };
 
   postUnpack = ''
@@ -24,12 +24,11 @@ stdenv.mkDerivation rec {
           --replace "dub remove" "\"${dubvar}\" remove"
   '';
 
-  nativeBuildInputs = [ dmd libevent rsync ];
+  nativeBuildInputs = [ dmd rdmd libevent rsync ];
   buildInputs = [ curl ];
 
   buildPhase = ''
-    export DMD=${dmd.out}/bin/dmd
-    ./build.sh
+    ${rdmd.out}/bin/rdmd ./build.d
   '';
 
   doCheck = !stdenv.isDarwin;
@@ -45,10 +44,14 @@ stdenv.mkDerivation rec {
     rm test/timeout.sh
     rm test/issue674-concurrent-dub.sh
     rm test/issue672-upgrade-optional.sh
+    rm test/issue877-auto-fetch-package-on-run.sh
     rm test/issue1574-addcommand.sh
     rm test/issue1524-maven-upgrade-dependency-tree.sh
     rm test/issue1416-maven-repo-pkg-supplier.sh
     rm test/issue1037-better-dependency-messages.sh
+    rm test/issue1040-run-with-ver.sh
+    rm test/issue1180-local-cache-broken.sh
+    rm test/issue1773-lint.sh
     rm test/interactive-remove.sh
     rm test/fetchzip.sh
     rm test/feat663-search.sh
