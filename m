From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] less: 608 -> 633
Date: Wed, 24 May 2023 08:15:10 +0000
Message-ID: <233768.patch.a7cd664d2b50@nixpkgs.nixlore.dev>
In-Reply-To: <233768@nixpkgs.nixlore.dev>
References: <233768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233768/commits/a7cd664d2b5002c974abb62b75785bc984a40966
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/less/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/misc/less/default.nix b/pkgs/tools/misc/less/default.nix
index 19f4c455965f..76b057235360 100644
--- a/pkgs/tools/misc/less/default.nix
+++ b/pkgs/tools/misc/less/default.nix
@@ -1,31 +1,21 @@
 { lib
 , stdenv
 , fetchurl
-, fetchpatch
 , ncurses
 , pcre2
 }:
 
 stdenv.mkDerivation rec {
   pname = "less";
-  version = "608";
+  version = "633";
 
   # Only tarballs on the website are valid releases,
   # other versions, e.g. git tags are considered snapshots.
   src = fetchurl {
     url = "https://www.greenwoodsoftware.com/less/less-${version}.tar.gz";
-    hash = "sha256-ppq+LgoSZ3fgIdO3OqMiLhsmHxDmRiTUHsB5aFpqwgk=";
+    hash = "sha256-LyAdZLgouIrzbf5s/bo+CBns4uRG6+YiSBMgmq7+0E8=";
   };
 
-  patches = [
-    (fetchpatch {
-      # https://github.com/advisories/GHSA-5xw7-xf7p-gm82
-      name = "CVE-2022-46663.patch";
-      url = "https://github.com/gwsw/less/commit/a78e1351113cef564d790a730d657a321624d79c.patch";
-      hash = "sha256-gWgCzoMt1WyVJVKYzkMq8HfaTlU1XUtC8fvNFUQT0sI=";
-    })
-  ];
-
   configureFlags = [
     # Look for ‘sysless’ in /etc.
     "--sysconfdir=/etc"
