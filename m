From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mcrypt: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:08:59 +0000
Message-ID: <601771.patch.7eab18d62546@nixpkgs.nixlore.dev>
In-Reply-To: <601771@nixpkgs.nixlore.dev>
References: <601771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601771/commits/7eab18d62546f26f92f087f62f918477b932b1ef
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcrypt/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/mc/mcrypt/package.nix b/pkgs/by-name/mc/mcrypt/package.nix
index b6d54a99db4c..bae798808875 100644
--- a/pkgs/by-name/mc/mcrypt/package.nix
+++ b/pkgs/by-name/mc/mcrypt/package.nix
@@ -24,11 +24,18 @@ stdenv.mkDerivation (finalAttrs: {
     ./gcc15.patch
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     libmcrypt
     libmhash
   ];
 
+  configureFlags = [
+    "LIBMCRYPT_CONFIG=${lib.getExe' (lib.getDev libmcrypt) "libmcrypt-config"}"
+  ];
+
   env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
 
   meta = {
