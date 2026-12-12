From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] xbase: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:37:59 +0000
Message-ID: <601270.patch.079c8cdaaa6f@nixpkgs.nixlore.dev>
In-Reply-To: <601270@nixpkgs.nixlore.dev>
References: <601270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601270/commits/079c8cdaaa6f69e000d420014ae637151288486c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212113759.CpKZsGwU3o1P-LoksyMUqooBt-tyTPz4o0ed29y1nt8@z>

---
 pkgs/by-name/xb/xbase/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/xb/xbase/package.nix b/pkgs/by-name/xb/xbase/package.nix
index e149e9f0ecf6b..26d8df7f17306 100644
--- a/pkgs/by-name/xb/xbase/package.nix
+++ b/pkgs/by-name/xb/xbase/package.nix
@@ -13,6 +13,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "17287kz1nmmm64y7zp9nhhl7slzlba09h6cc83w4mvsqwd9w882r";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   prePatch = "find . -type f -not -name configure -print0 | xargs -0 chmod -x";
   patches = [
     ./xbase-fixes.patch
@@ -34,6 +37,11 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i '1i#include <cstdarg>' xbase64/xbstring.cpp
   '';
 
+  # xbase64-config runs on the build platform
+  postInstall = ''
+    patchShebangs --build $out/bin/xbase64-config
+  '';
+
   meta = {
     homepage = "https://sourceforge.net/projects/xdb/";
     description = "C++ class library formerly known as XDB";
