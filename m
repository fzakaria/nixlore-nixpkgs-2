From: "Bas Alberts" <13686387+anticomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] add lttng-ust as native build input
Date: Thu, 14 Apr 2022 01:30:00 +0000
Message-ID: <168571.patch.621c45df658c@nixpkgs.nixlore.dev>
In-Reply-To: <168571@nixpkgs.nixlore.dev>
References: <168571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168571/commits/621c45df658cdb7d2fe72f57cb17223a36e68fd2
X-GitHub-Login: anticomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add lttng-ust as native build input such that the csharp dependency issue will automatically resolve when updated by codeql maintainers
---
 pkgs/development/tools/analysis/codeql/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/codeql/default.nix b/pkgs/development/tools/analysis/codeql/default.nix
index 565c480436e2..b814f7463d02 100644
--- a/pkgs/development/tools/analysis/codeql/default.nix
+++ b/pkgs/development/tools/analysis/codeql/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchzip, zlib, xorg, freetype, jdk11, curl, autoPatchelfHook }:
+{ lib, stdenv, fetchzip, zlib, xorg, freetype, jdk11, curl, lttng-ust, autoPatchelfHook }:
 
 stdenv.mkDerivation rec {
   pname = "codeql";
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
     jdk11
     stdenv.cc.cc.lib
     curl
+    lttng-ust
     autoPatchelfHook
   ];
 
