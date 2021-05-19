From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmTools: update distributions
Date: Wed, 19 May 2021 02:20:24 +0000
Message-ID: <123612.patch.eac381105715@nixpkgs.nixlore.dev>
In-Reply-To: <123612@nixpkgs.nixlore.dev>
References: <123612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123612/commits/eac381105715b16ae48ab9168de1c5d186ee6d34
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add Ubuntu 21.04
add Debian 10.09
remove "mktemp" from commonDebianPackages as it doesn't exist in latest
debian version and old versions work without it, too
---
 pkgs/build-support/vm/default.nix | 29 ++++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index f6be1b299f61..26c0e1e1b578 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -997,6 +997,23 @@ rec {
       packages = commonDebPackages ++ [ "diffutils" "libc-bin" ];
     };
 
+    ubuntu2104x86_64 = {
+      name = "ubuntu-21.04-hirsute-amd64";
+      fullName = "Ubuntu 21.04 Hirsute Hippo (amd64)";
+      packagesLists =
+        [ (fetchurl {
+            url = "mirror://ubuntu/dists/hirsute/main/binary-amd64/Packages.xz";
+            sha256 = "sha256-MJPu1K7xLSh8euH6MByreNWPxI49j6vN261gFt/eZCU=";
+          })
+          (fetchurl {
+            url = "mirror://ubuntu/dists/hirsute/universe/binary-amd64/Packages.xz";
+            sha256 = "sha256-jTUn5zjAutez0U3DhfV0nyCYzkMISlhWUwHckXaFYuA=";
+          })
+        ];
+      urlPrefix = "mirror://ubuntu";
+      packages = commonDebPackages ++ [ "diffutils" "libc-bin" ];
+    };
+
     debian8i386 = {
       name = "debian-8.11-jessie-i386";
       fullName = "Debian 8.11 Jessie (i386)";
@@ -1041,6 +1058,16 @@ rec {
       packages = commonDebianPackages;
     };
 
+    debian10x86_64 = {
+      name = "debian-10.9-buster";
+      fullName = "Debian 10.9 Buster (amd64)";
+      packagesList = fetchurl {
+        url = "http://snapshot.debian.org/archive/debian/20210518T203004Z/dists/buster/main/binary-amd64/Packages.xz";
+        sha256 = "sha256-k13toY1b3CX7GBPQ7Jm24OMqCEsgPlGK8M99x57o69o=";
+      };
+      urlPrefix = "mirror://debian";
+      packages = commonDebianPackages;
+    };
 
   };
 
@@ -1168,7 +1195,7 @@ rec {
     "passwd"
   ];
 
-  commonDebianPackages = commonDebPackages ++ [ "sysvinit" "diff" "mktemp" ];
+  commonDebianPackages = commonDebPackages ++ [ "sysvinit" "diff" ];
 
 
   /* A set of functions that build the Linux distributions specified
