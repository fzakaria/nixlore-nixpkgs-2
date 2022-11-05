From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchurl: accept SRI in hex and base32
Date: Sat, 05 Nov 2022 09:12:59 +0000
Message-ID: <199660.patch.9e4a954300ca@nixpkgs.nixlore.dev>
In-Reply-To: <199660@nixpkgs.nixlore.dev>
References: <199660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199660/commits/9e4a954300ca224ea31169f013d273b3abb70cdd
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- only implemented for sha256 and sha512
- applies also to fetchFrom* as those wrap fetchurl
---
 pkgs/build-support/fetchurl/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 28d2519f4232..4e7f98d03c4d 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -120,11 +120,20 @@ let
        else throw "`url` is not a string")
     else throw "fetchurl requires either `url` or `urls` to be set";
 
+  hash_split = lib.splitString "-" hash; # note: our base64 never allows "-" inside
+  hash_hash = if lib.length hash_split != 2 then "" else lib.elemAt hash_split 1;
+
   hash_ =
     # Many other combinations don't make sense, but this is the most common one:
     if hash != "" && sha256 != "" then throw "multiple hashes passed to fetchurl" else
 
-    if hash != "" then { outputHashAlgo = null; outputHash = hash; }
+    if lib.head hash_split == "sha256"
+      && (lib.stringLength hash_hash == 64 || lib.stringLength hash_hash == 52)
+        then { outputHashAlgo = "sha256"; outputHash = hash_hash; }
+    else if lib.head hash_split == "sha512"
+      && (lib.stringLength hash_hash == 128 || lib.stringLength hash_hash == 103)
+        then { outputHashAlgo = "sha512"; outputHash = hash_hash; }
+    else if hash != "" then { outputHashAlgo = null; outputHash = hash; }
     else if md5 != "" then throw "fetchurl does not support md5 anymore, please use sha256 or sha512"
     else if (outputHash != "" && outputHashAlgo != "") then { inherit outputHashAlgo outputHash; }
     else if sha512 != "" then { outputHashAlgo = "sha512"; outputHash = sha512; }
