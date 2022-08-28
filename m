From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] nix-fetchurl.nix: add support for __impure
Date: Sun, 28 Aug 2022 09:29:48 +0000
Message-ID: <188587.patch.e3e13bfe3a4c@nixpkgs.nixlore.dev>
In-Reply-To: <188587@nixpkgs.nixlore.dev>
References: <188587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188587/commits/e3e13bfe3a4c56ea7495aa6f45ae7310ff98a7b5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/nix-fetchurl.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchurl/nix-fetchurl.nix b/pkgs/build-support/fetchurl/nix-fetchurl.nix
index 9e7b5642cbdd..5d64c277326c 100644
--- a/pkgs/build-support/fetchurl/nix-fetchurl.nix
+++ b/pkgs/build-support/fetchurl/nix-fetchurl.nix
@@ -1,4 +1,5 @@
-# this file was copied from https://github.com/NixOS/nix
+# this file was copied from https://github.com/NixOS/nix and modified to
+# add support for marking fetches as __impure derivations.
 
 { system ? "" # obsolete
 , url
@@ -16,12 +17,12 @@
 , name ? baseNameOf (toString url)
 }:
 
-derivation {
+derivation ({
   builder = "builtin:fetchurl";
 
   # New-style output content requirements.
-  inherit outputHashAlgo outputHash;
   outputHashMode = if unpack || executable then "recursive" else "flat";
+  __impure = outputHash=="";
 
   inherit name url executable unpack;
 
@@ -40,4 +41,4 @@ derivation {
 
   # To make "nix-prefetch-url" work.
   urls = [ url ];
-}
+} // (if outputHash=="" then { } else { inherit outputHashAlgo outputHash; }))
