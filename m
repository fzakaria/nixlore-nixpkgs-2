From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] embree: compile on ARM
Date: Fri, 10 Mar 2023 04:06:23 +0000
Message-ID: <220433.patch.730423f48c9c@nixpkgs.nixlore.dev>
In-Reply-To: <220433@nixpkgs.nixlore.dev>
References: <220433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220433/commits/730423f48c9ce24e809ccce15da71565d522664b
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/embree/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/embree/default.nix b/pkgs/development/libraries/embree/default.nix
index 5cab69db676f..afab41dba849 100644
--- a/pkgs/development/libraries/embree/default.nix
+++ b/pkgs/development/libraries/embree/default.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation rec {
     "-DEMBREE_RAY_MASK=ON"
     "-DTBB_ROOT=${tbb}"
     "-DTBB_INCLUDE_DIR=${tbb.dev}/include"
+  ] ++ lib.optionals (stdenv.isAarch64) [
+    "-DEMBREE_ARM=ON"
   ];
 
 
