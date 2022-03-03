From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchurl: Set meta.position to caller pos
Date: Thu, 03 Mar 2022 11:36:25 +0000
Message-ID: <162609.patch.58c4b02ebac8@nixpkgs.nixlore.dev>
In-Reply-To: <162609@nixpkgs.nixlore.dev>
References: <162609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162609/commits/58c4b02ebac8ea4be90f1d2fc391dcd9a30276f9
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 776089dab999..f2e69a2ce022 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -4,6 +4,8 @@
 
 let
 
+  inherit (builtins) unsafeGetAttrPos;
+
   mirrors = import ./mirrors.nix;
 
   # Write the list of mirrors to a file that we can reuse between
@@ -37,6 +39,7 @@ let
 
 in
 
+args@
 { # URL to fetch.
   url ? ""
 
@@ -98,6 +101,15 @@ in
 
   # Additional packages needed as part of a fetch
 , nativeBuildInputs ? [ ]
+
+  # Source position for meta.position
+, pos ?
+    if (args?sha256) then unsafeGetAttrPos "sha256" args
+    else if (args?sha1) then unsafeGetAttrPos "sha1" args
+    else if (args?sha512) then unsafeGetAttrPos "sha512" args
+    else if (args?md5) then unsafeGetAttrPos "md5" args
+    else if (args?url) then unsafeGetAttrPos "url" args
+    else null
 }:
 
 assert sha512 != "" -> builtins.compareVersions "1.11" builtins.nixVersion <= 0;
@@ -161,6 +173,9 @@ stdenvNoCC.mkDerivation {
     curlOpts="$curlOpts --netrc-file $PWD/netrc"
   '';
 
-  inherit meta;
-  inherit passthru;
+  inherit
+    meta
+    passthru
+    pos
+    ;
 }
