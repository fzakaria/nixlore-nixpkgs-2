From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cmake-language-server: remove pyparsing dependency
Date: Thu, 04 Aug 2022 16:59:32 +0000
Message-ID: <185144.patch.1c1e0e03536d@nixpkgs.nixlore.dev>
In-Reply-To: <185144@nixpkgs.nixlore.dev>
References: <185144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185144/commits/1c1e0e03536de9df23bd4ffe7c343d88dcd43795
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This dependency is no longer necessary since v0.1.5
---
 .../tools/misc/cmake-language-server/default.nix           | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/tools/misc/cmake-language-server/default.nix b/pkgs/development/tools/misc/cmake-language-server/default.nix
index fcaac283029a..8f712e7238be 100644
--- a/pkgs/development/tools/misc/cmake-language-server/default.nix
+++ b/pkgs/development/tools/misc/cmake-language-server/default.nix
@@ -4,7 +4,6 @@
 , poetry
 , cmake-format
 , pygls
-, pyparsing
 , cmake
 , pytest-datadir
 , pytestCheckHook
@@ -30,11 +29,6 @@ buildPythonApplication rec {
     ./use-latest-pygls.patch
   ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace 'pyparsing = "^2.4"' 'pyparsing = "^3.0.6"'
-  '';
-
   nativeBuildInputs = [
     poetry
   ];
@@ -42,7 +36,6 @@ buildPythonApplication rec {
   propagatedBuildInputs = [
     cmake-format
     pygls
-    pyparsing
   ];
 
   checkInputs = [
