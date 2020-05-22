From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_fastd:_v18_=E2=86=92_v19?=
Date: Fri, 22 May 2020 20:45:25 +0000
Message-ID: <88630.patch.0ac0d41a1051@nixpkgs.nixlore.dev>
In-Reply-To: <88630@nixpkgs.nixlore.dev>
References: <88630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88630/commits/0ac0d41a105145f76d3e03f8795e892c7a67ba2b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://fastd.readthedocs.io/en/stable/releases/v19.html
---
 pkgs/tools/networking/fastd/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/fastd/default.nix b/pkgs/tools/networking/fastd/default.nix
index 2bf1d8e5d2c9..b92a349bc9c0 100644
--- a/pkgs/tools/networking/fastd/default.nix
+++ b/pkgs/tools/networking/fastd/default.nix
@@ -1,14 +1,15 @@
-{ stdenv, fetchgit, cmake, bison, pkgconfig
+{ stdenv, fetchFromGitHub, cmake, bison, pkgconfig
 , libuecc, libsodium, libcap, json_c }:
 
 stdenv.mkDerivation rec {
-  version = "18";
   pname = "fastd";
+  version = "19";
 
-  src = fetchgit {
-    url = "git://git.universe-factory.net/fastd";
+  src = fetchFromGitHub {
+    owner  = "Neoraider";
+    repo = "fastd";
     rev = "refs/tags/v${version}";
-    sha256 = "0c9v3igv3812b3jr7jk75a2np658yy00b3i4kpbpdjgvqzc1jrq8";
+    sha256 = "1h3whjvy2n2cyvbkbg4y1z9vlrn790spzbdhj4glwp93xcykhz5i";
   };
 
   postPatch = ''
