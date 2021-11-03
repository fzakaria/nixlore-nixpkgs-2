From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] glog: Simpler approach to fix tests.
Date: Wed, 03 Nov 2021 23:18:09 +0000
Message-ID: <144561.patch.8b9d12e3fa2b@nixpkgs.nixlore.dev>
In-Reply-To: <144561@nixpkgs.nixlore.dev>
References: <144561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144561/commits/8b9d12e3fa2bc75d57d9275ca83ad192794b7d50
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See:
* https://github.com/NixOS/nixpkgs/pull/144561#discussion_r742468811
* https://github.com/NixOS/nixpkgs/pull/108496
---
 pkgs/development/libraries/glog/default.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/glog/default.nix b/pkgs/development/libraries/glog/default.nix
index f632ac45c139..38cd40377a5c 100644
--- a/pkgs/development/libraries/glog/default.nix
+++ b/pkgs/development/libraries/glog/default.nix
@@ -26,21 +26,17 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [ gflags ];
 
-  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+    # Mak CMake place RPATHs such that tests will find the built libraries.
+    # See https://github.com/NixOS/nixpkgs/pull/144561#discussion_r742468811 and https://github.com/NixOS/nixpkgs/pull/108496
+    "-DCMAKE_SKIP_BUILD_RPATH=OFF"
+  ];
 
   # TODO: Re-enable Darwin tests once we're on a release that has https://github.com/google/glog/issues/709#issuecomment-960381653 fixed
   doCheck = !stdenv.isDarwin;
   checkInputs = [ perl ];
 
-  # Add `build/` directory (`$PWD`) to LD_LIBRARY_PATH so that the built library
-  # can be loaded for the tests.
-  # Adding to LD_LIBRARY_PATH correctly is nontrivial:
-  #   https://jdhao.github.io/2021/07/03/ld_library_path_empty_item/
-  #   https://unix.stackexchange.com/questions/162891/append-to-path-like-variable-without-creating-leading-colon-if-unset
-  preCheck = ''
-    export LD_LIBRARY_PATH=''${LD_LIBRARY_PATH:+''${LD_LIBRARY_PATH}:}''$PWD
-  '';
-
   meta = with lib; {
     homepage = "https://github.com/google/glog";
     license = licenses.bsd3;
