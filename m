From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] mpfr: apply patch from upstream
Date: Fri, 09 Dec 2022 09:46:51 +0000
Message-ID: <205270.patch.cfe4a8d8702a@nixpkgs.nixlore.dev>
In-Reply-To: <205270@nixpkgs.nixlore.dev>
References: <205270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205270/commits/cfe4a8d8702a18389e95c81d89c15adf87bc1b40
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.inria.fr/mpfr/mpfr/-/issues/1

https://hydra.nixos.org/build/200151047
https://hydra.nixos.org/build/200136667
https://hydra.nixos.org/build/200412284
---
 pkgs/development/libraries/mpfr/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mpfr/default.nix b/pkgs/development/libraries/mpfr/default.nix
index 76d2c9e0ece9..45a443ffb139 100644
--- a/pkgs/development/libraries/mpfr/default.nix
+++ b/pkgs/development/libraries/mpfr/default.nix
@@ -11,7 +11,7 @@
 # files.
 
 stdenv.mkDerivation rec {
-  version = "4.1.1";
+  version = "4.1.1_p1";
   pname = "mpfr";
 
   src = fetchurl {
@@ -22,6 +22,13 @@ stdenv.mkDerivation rec {
     hash = "sha256-/9GVvVZ9uv/DuYsj/QCq0FN2gMmJYXHkT+P/eeKKwz0=";
   };
 
+  patches = [
+    (fetchurl { # https://gitlab.inria.fr/mpfr/mpfr/-/issues/1
+      url = "https://www.mpfr.org/mpfr-4.1.1/patch01";
+      hash = "sha256-gKPCcJviGsqsEqnMmYiNY6APp3+3VXbyBf6LoZhP9Eo=";
+    })
+  ];
+
   outputs = [ "out" "dev" "doc" "info" ];
 
   strictDeps = true;
