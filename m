From: "Pascal Bach" <pascal.bach@siemens.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libctemplate: 2.3 -> 2.4
Date: Tue, 22 Dec 2020 21:07:32 +0000
Message-ID: <107423.patch.8befd4fe9c99@nixpkgs.nixlore.dev>
In-Reply-To: <107423@nixpkgs.nixlore.dev>
References: <107423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107423/commits/8befd4fe9c9963c3cab40e97c5f7017d018d866f
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Switches to python3
- Can now be cross compiled
- Don't fetch the source tarball from github, use the fetcher instead
---
 .../libraries/libctemplate/default.nix          | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/libctemplate/default.nix b/pkgs/development/libraries/libctemplate/default.nix
index 35707834c086..97d67c8f1738 100644
--- a/pkgs/development/libraries/libctemplate/default.nix
+++ b/pkgs/development/libraries/libctemplate/default.nix
@@ -1,21 +1,26 @@
-{ stdenv, fetchurl, python2 }:
+{ stdenv, fetchFromGitHub, python3, autoconf, automake, libtool }:
 
 stdenv.mkDerivation rec {
   pname = "ctemplate";
 
-  version = "2.3";
+  version = "2.4";
 
-  src = fetchurl {
-    url = "https://github.com/OlafvdSpek/ctemplate/archive/ctemplate-${version}.tar.gz";
-    sha256 = "0mi5g2xlws10z1g4x0cj6kd1r673kkav35pgzyqxa1w47xnwprcr";
+
+  src = fetchFromGitHub {
+    owner = "OlafvdSpek";
+    repo = "ctemplate";
+    rev = "ctemplate-${version}";
+    sha256 = "1x0p5yym6vvcx70pm8ihnbxxrl2wnblfp72ih5vjyg8mzkc8cxrr";
   };
 
-  buildInputs = [ python2 ];
+  nativeBuildInputs = [ python3 autoconf automake libtool ];
 
   postPatch = ''
     patchShebangs .
   '';
 
+  preConfigure = "./autogen.sh";
+
   meta = {
     description = "A simple but powerful template language for C++";
     longDescription = ''
