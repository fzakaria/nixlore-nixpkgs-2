From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libnixxml: patch /bin/bash path
Date: Sun, 02 May 2021 20:14:39 +0000
Message-ID: <121533.patch.64c2e1533a8c@nixpkgs.nixlore.dev>
In-Reply-To: <121533@nixpkgs.nixlore.dev>
References: <121533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121533/commits/64c2e1533a8c43124df85bcf1f7c4043b507cc7c
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libnixxml/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libnixxml/default.nix b/pkgs/development/libraries/libnixxml/default.nix
index 62440487e0fd..48edfbfce2c0 100644
--- a/pkgs/development/libraries/libnixxml/default.nix
+++ b/pkgs/development/libraries/libnixxml/default.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub, lib, stdenv, autoreconfHook, pkg-config, libxml2, gd, glib, getopt, libxslt, nix }:
+{ fetchFromGitHub, lib, stdenv, autoreconfHook, pkg-config, libxml2, gd, glib, getopt, libxslt, nix, bash}:
 
 stdenv.mkDerivation {
   pname = "libnixxml";
@@ -11,11 +11,15 @@ stdenv.mkDerivation {
     sha256 = "sha256-HKQnCkO1TDs1e0MDil0Roq4YRembqRHQvb7lK3GAftQ=";
   };
 
-  postPatch = ''
+  prePatch = ''
     # Remove broken test
     substituteInPlace tests/draw/Makefile.am \
       --replace "draw-wrong.sh" ""
     rm tests/draw/draw-wrong.sh
+
+    # Fix bash path
+    substituteInPlace scripts/nixexpr2xml.in \
+      --replace "/bin/bash" "${bash}/bin/bash"
   '';
 
   preAutoreconf = ''
@@ -35,6 +39,7 @@ stdenv.mkDerivation {
     libxslt
   ];
   buildInputs = [
+    bash
     libxml2
     gd.dev
     glib
