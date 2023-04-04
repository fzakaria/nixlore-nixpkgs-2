From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.testpath: fixup optional -> optionalString
Date: Tue, 04 Apr 2023 20:52:16 +0000
Message-ID: <224705.patch.f36ed3c45330@nixpkgs.nixlore.dev>
In-Reply-To: <224705@nixpkgs.nixlore.dev>
References: <224705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224705/commits/f36ed3c45330be5765d5c42371246d8872c9f55f
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #223776
---
 pkgs/development/python-modules/testpath/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/testpath/default.nix b/pkgs/development/python-modules/testpath/default.nix
index 95972cda4143..5635a6156159 100644
--- a/pkgs/development/python-modules/testpath/default.nix
+++ b/pkgs/development/python-modules/testpath/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   # exe are only required when testpath is used on windows
   # https://github.com/jupyter/testpath/blob/de8ca59539eb23b9781e55848b7d2646c8c61df9/testpath/commands.py#L128
-  preBuild = lib.optional (!stdenv.targetPlatform.isWindows) ''
+  preBuild = lib.optionalString (!stdenv.targetPlatform.isWindows) ''
     rm testpath/cli-32.exe testpath/cli-64.exe
   '';
 
