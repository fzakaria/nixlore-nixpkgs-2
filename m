From: "tbodt" <tbodt@tbodt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] znc: build with argon2 hash support
Date: Sun, 13 Dec 2026 18:58:38 +0000
Message-ID: <601970.patch.7517e058af6d@nixpkgs.nixlore.dev>
In-Reply-To: <601970@nixpkgs.nixlore.dev>
References: <601970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601970/commits/7517e058af6d623ca8cb06546fa503c1c2325808
X-GitHub-Login: tbodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZNC 1.9 upgrades the default hash function from sha256 to argon2. I am migrating my znc installation to nix, so my saved password hash is argon2, but the nix znc doesn't support it so I can't log in.
---
 pkgs/by-name/zn/znc/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zn/znc/package.nix b/pkgs/by-name/zn/znc/package.nix
index 94c7c837a7b9..f068a2411d94 100644
--- a/pkgs/by-name/zn/znc/package.nix
+++ b/pkgs/by-name/zn/znc/package.nix
@@ -17,6 +17,8 @@
   icu,
   withZlib ? true,
   zlib,
+  withArgon ? true,
+  libargon2,
   withIPv6 ? true,
   withDebug ? false,
   testers,
@@ -53,7 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withTcl tcl
   ++ lib.optional withCyrus cyrus_sasl
   ++ lib.optional withUnicode icu
-  ++ lib.optional withZlib zlib;
+  ++ lib.optional withZlib zlib
+  ++ lib.optional withArgon libargon2;
 
   configureFlags = [
     (lib.enableFeature withPerl "perl")
@@ -61,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.enableFeature withTcl "tcl")
     (lib.withFeatureAs withTcl "tcl" "${tcl}/lib")
     (lib.enableFeature withCyrus "cyrus")
+    (lib.enableFeature withArgon "argon")
   ]
   ++ lib.optionals (!withIPv6) [ "--disable-ipv6" ]
   ++ lib.optionals withDebug [ "--enable-debug" ];
