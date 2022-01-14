From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbgpd: 6.8p0 -> 7.2
Date: Fri, 14 Jan 2022 08:15:30 +0000
Message-ID: <154986.patch.c2198930a6cd@nixpkgs.nixlore.dev>
In-Reply-To: <154986@nixpkgs.nixlore.dev>
References: <154986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154986/commits/c2198930a6cd6f5b204b11e86e4cacf4e58634ca
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix typo in pname.

- OPENBSD_BRANCH is gone, and I couldn't find an obvious replacement
  ("VERSION" is now .gitignore'd) so we can't rely on this to check
  consistency. Instead, derive the fetched version from a single
  variable.

- We make that variable the "version" of the derivation so that bots can
  figure out what to bump when a new release is out.
---
 pkgs/servers/openbgpd/default.nix | 36 +++++++++++++------------------
 1 file changed, 15 insertions(+), 21 deletions(-)

diff --git a/pkgs/servers/openbgpd/default.nix b/pkgs/servers/openbgpd/default.nix
index 20b8699aef54..e417a3de665d 100644
--- a/pkgs/servers/openbgpd/default.nix
+++ b/pkgs/servers/openbgpd/default.nix
@@ -1,37 +1,31 @@
 { lib, stdenv, fetchFromGitHub, autoconf, automake, libtool, m4, bison }:
 
-let
-  openbsd_version =
-    "OPENBSD_6_8"; # This has to be equal to ${src}/OPENBSD_BRANCH
-  openbsd = fetchFromGitHub {
-    name = "portable";
-    owner = "openbgpd-portable";
-    repo = "openbgpd-openbsd";
-    rev = openbsd_version;
-    sha256 = "sha256-vCVK5k4g6aW2z2fg7Kv0uvkX7f34aRc8K2myb3jjl6w=";
-  };
-in stdenv.mkDerivation rec {
-  pname = "opengpd";
-  version = "6.8p0";
+stdenv.mkDerivation rec {
+  pname = "openbgpd";
+  version = "7.2";
 
   src = fetchFromGitHub {
     owner = "openbgpd-portable";
     repo = "openbgpd-portable";
     rev = version;
-    sha256 = "sha256-TKs6tt/SCWes6kYAGIrSShZgOLf7xKh26xG3Zk7wCCw=";
+    sha256 = "sha256-Q0hnDeGcCOhXAe1j3VRKt7q6hRcjgt8dqa3EoxTuHiI=";
   };
 
   nativeBuildInputs = [ autoconf automake libtool m4 bison ];
 
-  preConfigure = ''
+  # Merge the OpenBSD and portable trees and apply portablity patches.
+  preConfigure = let
+    openbsd-src = fetchFromGitHub {
+      name = "portable";
+      owner = "openbgpd-portable";
+      repo = "openbgpd-openbsd";
+      rev = "openbgpd-${version}";
+      sha256 = "sha256-kflTy6+2TrkP/hn4xjyeSeTbDLGvCKoJ8n5toRkAYFw=";
+    };
+  in ''
     mkdir ./openbsd
-    cp -r ${openbsd}/* ./openbsd/
+    cp -r ${openbsd-src}/* ./openbsd/
     chmod -R +w ./openbsd
-    openbsd_version=$(cat ./OPENBSD_BRANCH)
-    if [ "$openbsd_version" != "${openbsd_version}" ]; then
-      echo "OPENBSD VERSION does not match"
-      exit 1
-    fi
     ./autogen.sh
   '';
 
