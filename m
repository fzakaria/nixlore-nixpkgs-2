From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] cde: fix build with libxcrypt
Date: Sat, 16 Jul 2022 21:07:13 +0000
Message-ID: <181764.patch.fb591b9d8b82@nixpkgs.nixlore.dev>
In-Reply-To: <181764@nixpkgs.nixlore.dev>
References: <181764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181764/commits/fb591b9d8b825b2fab6771b0d2ecf475028c5bfd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/cde/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/cde/default.nix b/pkgs/tools/package-management/cde/default.nix
index 5e86e2affb32..43a32eccda16 100644
--- a/pkgs/tools/package-management/cde/default.nix
+++ b/pkgs/tools/package-management/cde/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub }:
+{ lib, stdenv, fetchFromGitHub, libxcrypt }:
 
 stdenv.mkDerivation rec {
   pname = "cde";
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
   # useful.
   preferLocalBuild = true;
 
+  buildInputs = [ libxcrypt ];
+
   patchBuild = ''
     sed -i -e '/install/d' $src/Makefile
   '';
