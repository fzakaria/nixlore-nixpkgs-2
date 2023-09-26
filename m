From: "Pavel Sobolev" <paveloom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mecab: add support for the UTF-8 charset
Date: Tue, 26 Sep 2023 18:06:23 +0000
Message-ID: <257480.patch.a5d66a9fab10@nixpkgs.nixlore.dev>
In-Reply-To: <257480@nixpkgs.nixlore.dev>
References: <257480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257480/commits/a5d66a9fab1074ad16edeabe8b275f48d3be842c
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/mecab/base.nix   | 4 ++++
 pkgs/tools/text/mecab/ipadic.nix | 7 ++++---
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/text/mecab/base.nix b/pkgs/tools/text/mecab/base.nix
index c44c899b82b4..d52d4e907730 100644
--- a/pkgs/tools/text/mecab/base.nix
+++ b/pkgs/tools/text/mecab/base.nix
@@ -9,5 +9,9 @@ finalAttrs: {
     hash = "sha256-4HMyV4MTW3LmZhRceBu0j62lg9UiT7JJD7bBQDumnFk=";
   };
 
+  configureFlags = [
+    "--with-charset=utf8"
+  ];
+
   doCheck = true;
 }
diff --git a/pkgs/tools/text/mecab/ipadic.nix b/pkgs/tools/text/mecab/ipadic.nix
index 654d4928ee59..61d23f87a8ce 100644
--- a/pkgs/tools/text/mecab/ipadic.nix
+++ b/pkgs/tools/text/mecab/ipadic.nix
@@ -12,7 +12,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ mecab-nodic ];
 
-  configurePhase = ''
-    ./configure --with-dicdir="$out"
-  '';
+  configureFlags = [
+    "--with-charset=utf8"
+    "--with-dicdir=${placeholder "out"}"
+  ];
 })
