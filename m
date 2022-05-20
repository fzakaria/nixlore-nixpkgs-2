From: "Matthias Treydte" <mt@waldheinz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginx: simplify the postInstall phase
Date: Fri, 20 May 2022 07:31:11 +0000
Message-ID: <173721.patch.ecb166b3e389@nixpkgs.nixlore.dev>
In-Reply-To: <173721@nixpkgs.nixlore.dev>
References: <173721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173721/commits/ecb166b3e3890504af0828bfd2e03edd6f720971
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per suggestion from @ajs124, we can rely on the
"move-sbin" setup hook to move the executable
to $out/bin instead of doing it manually and
simplify accoringly.
---
 pkgs/servers/http/nginx/generic.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 039139e9083c..4e0572b10393 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -22,7 +22,7 @@ outer@{ lib, stdenv, fetchurl, fetchpatch, openssl, zlib, pcre, libxml2, libxslt
 , extraPatches ? []
 , fixPatch ? p: p
 , preConfigure ? ""
-, postInstall ? null
+, postInstall ? ""
 , meta ? null
 , nginx-doc ? outer.nginx-doc
 , passthru ? { tests = {}; }
@@ -165,9 +165,7 @@ stdenv.mkDerivation {
   postInstall =
     let
       noSourceRefs = lib.concatMapStrings (m: "remove-references-to -t ${m.src} $out/sbin/nginx\n") modules;
-    in noSourceRefs + (if postInstall != null then postInstall else ''
-      mv $out/sbin $out/bin
-    '');
+    in noSourceRefs + postInstall;
 
   passthru = {
     modules = modules;
