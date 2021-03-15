From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpython: allow $out reference again
Date: Mon, 15 Mar 2021 00:41:27 +0000
Message-ID: <116366.patch.b45c06fde8b5@nixpkgs.nixlore.dev>
In-Reply-To: <116366@nixpkgs.nixlore.dev>
References: <116366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116366/commits/b45c06fde8b5ff9f09c488738097a1514e95fa4b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This regression got introduced with 738746a34b675297624338ab9aa3adb3d3cd4cf6
---
 pkgs/development/interpreters/python/cpython/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index fdc60b44bfbd..72b47b7afd3d 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -330,6 +330,7 @@ in with passthru; stdenv.mkDerivation {
   postInstall = let
     # References *not* to nuke from (sys)config files
     keep-references = concatMapStringsSep " " (val: "-e ${val}") ([
+      (placeholder "out")
     ] ++ optionals tzdataSupport [
       tzdata
     ]);
