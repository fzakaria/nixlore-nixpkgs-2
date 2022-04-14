From: "Bas Alberts" <13686387+anticomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] remove lttng-ust dependency
Date: Thu, 14 Apr 2022 01:30:01 +0000
Message-ID: <168571.patch.96e14fcd702d@nixpkgs.nixlore.dev>
In-Reply-To: <168571@nixpkgs.nixlore.dev>
References: <168571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168571/commits/96e14fcd702d619ed31b373b14d2ca0385cba377
X-GitHub-Login: anticomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as per review, remove lttng-ust dependency until library dependency issues are resolved upstream, re-add in a future update
---
 pkgs/development/tools/analysis/codeql/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/codeql/default.nix b/pkgs/development/tools/analysis/codeql/default.nix
index b814f7463d02..565c480436e2 100644
--- a/pkgs/development/tools/analysis/codeql/default.nix
+++ b/pkgs/development/tools/analysis/codeql/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchzip, zlib, xorg, freetype, jdk11, curl, lttng-ust, autoPatchelfHook }:
+{ lib, stdenv, fetchzip, zlib, xorg, freetype, jdk11, curl, autoPatchelfHook }:
 
 stdenv.mkDerivation rec {
   pname = "codeql";
@@ -27,7 +27,6 @@ stdenv.mkDerivation rec {
     jdk11
     stdenv.cc.cc.lib
     curl
-    lttng-ust
     autoPatchelfHook
   ];
 
