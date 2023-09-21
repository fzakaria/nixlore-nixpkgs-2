From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] vpcs: drop gcc
Date: Thu, 21 Sep 2023 08:49:01 +0000
Message-ID: <256458.patch.7d26c1d0fee6@nixpkgs.nixlore.dev>
In-Reply-To: <256458@nixpkgs.nixlore.dev>
References: <256458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256458/commits/7d26c1d0fee6afb88ea4daff3a52f2446dc11e75
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/vpcs/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/vpcs/default.nix b/pkgs/applications/virtualization/vpcs/default.nix
index 9623d794b523..be3e8002d934 100644
--- a/pkgs/applications/virtualization/vpcs/default.nix
+++ b/pkgs/applications/virtualization/vpcs/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, gcc, testers, vpcs }:
+{ lib, stdenv, fetchFromGitHub, testers, vpcs }:
 
 stdenv.mkDerivation rec {
   pname = "vpcs";
@@ -11,7 +11,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-OKi4sC4fmKtkJkkpHZ6OfeIDaBafVrJXGXh1R6gLPFY=";
   };
 
-  buildInputs = [ gcc ];
+  postPatch = ''
+    substituteInPlace src/Makefile.osx \
+      --replace "gcc" "${stdenv.cc.targetPrefix}cc"
+  '';
 
   buildPhase = ''(
     cd src
