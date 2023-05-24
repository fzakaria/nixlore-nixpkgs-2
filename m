From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wasmedge: fix version
Date: Wed, 24 May 2023 03:10:54 +0000
Message-ID: <233724.patch.47f76bde145d@nixpkgs.nixlore.dev>
In-Reply-To: <233724@nixpkgs.nixlore.dev>
References: <233724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233724/commits/47f76bde145da7a1c90f2ccb1ab7cba41ae40099
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/wasmedge/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/wasmedge/default.nix b/pkgs/development/tools/wasmedge/default.nix
index f925970ac93d..d4f766237fca 100644
--- a/pkgs/development/tools/wasmedge/default.nix
+++ b/pkgs/development/tools/wasmedge/default.nix
@@ -3,7 +3,6 @@
 , llvmPackages
 , boost
 , cmake
-, gtest
 , spdlog
 , libxml2
 , libffi
@@ -46,6 +45,10 @@ stdenv.mkDerivation rec {
     "-DWASMEDGE_FORCE_DISABLE_LTO=ON"
   ];
 
+  postPatch = ''
+    echo -n $version > VERSION
+  '';
+
   meta = with lib; {
     homepage = "https://wasmedge.org/";
     license = with licenses; [ asl20 ];
