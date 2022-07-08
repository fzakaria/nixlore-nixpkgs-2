From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdnsd: fix build
Date: Fri, 08 Jul 2022 23:44:44 +0000
Message-ID: <180795.patch.0d998debdd98@nixpkgs.nixlore.dev>
In-Reply-To: <180795@nixpkgs.nixlore.dev>
References: <180795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180795/commits/0d998debdd98231d3595f5a17f9a3d853aa88ed7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d61e62804a5aba5ebda9a3a173fb68f23591172e)
---
 pkgs/tools/networking/pdnsd/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/pdnsd/default.nix b/pkgs/tools/networking/pdnsd/default.nix
index d797833618cc..605168493e6a 100644
--- a/pkgs/tools/networking/pdnsd/default.nix
+++ b/pkgs/tools/networking/pdnsd/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl }:
+{ lib, stdenv, fetchurl, fetchpatch }:
 
 stdenv.mkDerivation rec {
   pname = "pdnsd";
@@ -9,7 +9,16 @@ stdenv.mkDerivation rec {
     sha256 = "0yragv5zk77a1hfkpnsh17vvsw8b14d6mzfng4bb7i58rb83an5v";
   };
 
-  patchPhase = ''
+  patches =
+    # fix build with linux headers >= 5.13
+    lib.optional stdenv.isLinux
+      (fetchpatch {
+        name = "fix-build-linux-headers-gte-5.13.patch";
+        url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/net-dns/pdnsd/files/pdnsd-1.2.9a-linux-5.13_build_fix.patch?id=7ce35657f269c3b7016e8940ad36e59cf06e12a4";
+        hash = "sha256-Sh/0ZyiQpDvFZOWE9OCQ9+ocXurjzJvrE4WNWaGwAwk=";
+      });
+
+  postPatch = ''
     sed -i 's/.*(cachedir).*/:/' Makefile.in
   '';
 
