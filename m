From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] libarchive: apply security fixes from 3.7.1 and 3.7.2
Date: Tue, 10 Oct 2023 07:11:09 +0000
Message-ID: <260159.patch.7a54fc758b1d@nixpkgs.nixlore.dev>
In-Reply-To: <260159@nixpkgs.nixlore.dev>
References: <260159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260159/commits/7a54fc758b1d6f519e8377c1c555cfa526b1c211
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No CVE ID seems to have been assigned to this.

https://github.com/libarchive/libarchive/commit/ee312cfd05c1d1d38f3a5dd10872b97cbc11902c
https://github.com/libarchive/libarchive/commit/1b4e0d0f9d445ba3e4d0c7db7ce0b30300572fe8
---
 pkgs/development/libraries/libarchive/default.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
index c8f050c300ce..2868ca921953 100644
--- a/pkgs/development/libraries/libarchive/default.nix
+++ b/pkgs/development/libraries/libarchive/default.nix
@@ -43,6 +43,19 @@ assert xarSupport -> libxml2 != null;
 
   outputs = [ "out" "lib" "dev" ];
 
+  patches = [
+    (fetchpatch {
+      name = "security-fixes-pax-writer.patch";
+      url = "https://github.com/libarchive/libarchive/commit/1b4e0d0f9d445ba3e4d0c7db7ce0b30300572fe8.patch";
+      hash = "sha256-Ei0FMBu0SKZhJdOzHni/gyi8VTmF2cC0K4gEJDSPXpU=";
+    })
+    (fetchpatch {
+      name = "security-fixes-cpio-list_item_verbose.patch";
+      url = "https://github.com/libarchive/libarchive/commit/ee312cfd05c1d1d38f3a5dd10872b97cbc11902c.patch";
+      hash = "sha256-n1cZBgRmcNCx+PzGub5KE/TMY1oPXihMTVjkdF9Ws3k=";
+    })
+  ];
+
   postPatch = let
     skipTestPaths = [
       # test won't work in nix sandbox
@@ -122,7 +135,7 @@ assert xarSupport -> libxml2 != null;
 })).overrideAttrs(previousAttrs:
   assert previousAttrs.version == "3.6.2";
   lib.optionalAttrs stdenv.hostPlatform.isStatic {
-    patches = [
+    patches = previousAttrs.patches ++ [
       # fixes static linking; upstream in releases after 3.6.2
       # https://github.com/libarchive/libarchive/pull/1825 merged upstream
       (fetchpatch {
