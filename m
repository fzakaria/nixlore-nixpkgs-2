From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fetchpatch: enable support for hash, sha512
Date: Sat, 27 Nov 2021 08:22:45 +0000
Message-ID: <147572.patch.43c94c0d55c8@nixpkgs.nixlore.dev>
In-Reply-To: <147572@nixpkgs.nixlore.dev>
References: <147572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147572/commits/43c94c0d55c8ade1afc54992d1e1ce8e79e4e12d
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchpatch/default.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
index 71c0d4664983..4ee71b4e9b69 100644
--- a/pkgs/build-support/fetchpatch/default.nix
+++ b/pkgs/build-support/fetchpatch/default.nix
@@ -12,8 +12,26 @@ in
 { stripLen ? 0, extraPrefix ? null, excludes ? [], includes ? [], revert ? false, ... }@args:
 
 let
+  urls_ =
+    if args ? urls && args.urls != [] && !(args ? url) then
+      (if lib.isList args.urls then args.urls
+       else throw "`urls` is not a list")
+    else if args ? url && args.url != "" && !(args ? urls) then
+      (if lib.isString args.url then [args.url]
+       else throw "`url` is not a string")
+    else throw "fetchpatch requires either `url` or `urls` to be set";
+
+  hash =
+    if args ? hash then { outputHashAlgo = null; outputHash = args.hash; }
+    else if args ? md5 then throw "fetchpatch does not support md5 anymore, please use sha256 or sha512"
+    else if (args ? outputHash && args ? outputHashAlgo) then { inherit (args) outputHashAlgo outputHash; }
+    else if args ? sha512 then { outputHashAlgo = "sha512"; outputHash = args.sha512; }
+    else if args ? sha256 then { outputHashAlgo = "sha256"; outputHash = args.sha256; }
+    else if args ? sha1 then { outputHashAlgo = "sha1";   outputHash = args.sha1; }
+    else throw "fetchpatch requires a hash for fixed-output derivation: ${lib.concatStringsSep ", " urls_}";
+
   # Make base-64 encoded SRI hash filename-safe using RFC 4648 §5
-  tmpname = lib.replaceStrings [ "+" "/" "=" ] [ "-" "_" "" ] args.sha256;
+  tmpname = lib.replaceStrings [ "+" "/" "=" ] [ "-" "_" "" ] (if hash.outputHashAlgo != null then hash.outputHashAlgo + "-" + hash.outputHash else hash.outputHash);
 in
 fetchurl ({
   postFetch = ''
