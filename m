From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] mbedtls: add bashNonInteractive for the key_ladder_demo.sh shebang
Date: Sun, 13 Dec 2026 20:23:16 +0000
Message-ID: <602000.patch.553669a6de0e@nixpkgs.nixlore.dev>
In-Reply-To: <602000@nixpkgs.nixlore.dev>
References: <602000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602000/commits/553669a6de0e56f4a514d6626e4765952c8a7362
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mb/mbedtls/generic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mb/mbedtls/generic.nix b/pkgs/by-name/mb/mbedtls/generic.nix
index a991521f0c66..e8cc38d1ce9c 100644
--- a/pkgs/by-name/mb/mbedtls/generic.nix
+++ b/pkgs/by-name/mb/mbedtls/generic.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   version,
   hash,
   patches ? [ ],
@@ -45,6 +46,10 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
+  buildInputs = [
+    bashNonInteractive # Shebang of bin/key_ladder_demo.sh
+  ];
+
   # trivialautovarinit on clang causes test failures
   hardeningDisable = lib.optional stdenv.cc.isClang "trivialautovarinit";
 
