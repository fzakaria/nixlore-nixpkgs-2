From: "Zenithal" <i@zenithal.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxychains-ng: 4.15 -> 4.16
Date: Sun, 23 Jan 2022 15:58:43 +0000
Message-ID: <156338.patch.acd695f90171@nixpkgs.nixlore.dev>
In-Reply-To: <156338@nixpkgs.nixlore.dev>
References: <156338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156338/commits/acd695f9017120c155bb700b66685ba03627b8d7
X-GitHub-Login: ZenithalHourlyRate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/proxychains-ng/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/networking/proxychains-ng/default.nix b/pkgs/tools/networking/proxychains-ng/default.nix
index 6a131af03117..35a6c7d7f875 100644
--- a/pkgs/tools/networking/proxychains-ng/default.nix
+++ b/pkgs/tools/networking/proxychains-ng/default.nix
@@ -1,29 +1,19 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, fetchpatch
 }:
 
 stdenv.mkDerivation rec {
   pname = "proxychains-ng";
-  version = "4.15";
+  version = "4.16";
 
   src = fetchFromGitHub {
     owner = "rofl0r";
     repo = pname;
     rev = "v${version}";
-    sha256 = "128d502y8pn7q2ls6glx9bvibwzfh321sah5r5li6b6iywh2zqlc";
+    sha256 = "sha256-uu/zN6W0ue526/3a9QeYg6J4HLaovZJVOYXksjouYok=";
   };
 
-  patches = [
-    # Fix build on aarch64-darwin, should be removed in v4.16
-    # https://github.com/rofl0r/proxychains-ng/issues/400
-    (fetchpatch {
-      url = "https://github.com/rofl0r/proxychains-ng/commit/7de7dd0de1ff387a627620ac3482b4cd9b3fba95.patch?full_index=1";
-      sha256 = "sha256-m3a4Jal8L7w+xA0OJTPU68ILTaKgiITgsM1WVxuMce0=";
-    })
-  ];
-
   meta = with lib; {
     description = "A preloader which hooks calls to sockets in dynamically linked programs and redirects it through one or more socks/http proxies";
     homepage = "https://github.com/rofl0r/proxychains-ng";
