From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pmbootstrap: Mark broken on darwin-arm64.
Date: Fri, 19 Nov 2021 03:15:07 +0000
Message-ID: <146576.patch.d29dd7f3f329@nixpkgs.nixlore.dev>
In-Reply-To: <146576@nixpkgs.nixlore.dev>
References: <146576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146576/commits/d29dd7f3f329cbb702dd69247c5fb0b9f75c7365
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to help get to zero Hydra failures.
---
 pkgs/tools/misc/pmbootstrap/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/pmbootstrap/default.nix b/pkgs/tools/misc/pmbootstrap/default.nix
index 98616f401fab..dfebfbddd507 100644
--- a/pkgs/tools/misc/pmbootstrap/default.nix
+++ b/pkgs/tools/misc/pmbootstrap/default.nix
@@ -1,4 +1,4 @@
-{ lib, git, openssl, makeWrapper, buildPythonApplication, pytestCheckHook, ps
+{ stdenv, lib, git, openssl, makeWrapper, buildPythonApplication, pytestCheckHook, ps
 , fetchPypi, fetchFromGitLab }:
 
 buildPythonApplication rec {
@@ -87,6 +87,9 @@ buildPythonApplication rec {
 
   makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ git openssl ]}" ];
 
+  # https://github.com/NixOS/nixpkgs/pull/146576#issuecomment-974267651
+  broken = stdenv.isDarwin && stdenv.isAarch64;
+
   meta = with lib; {
     description = "Sophisticated chroot/build/flash tool to develop and install postmarketOS";
     homepage = "https://gitlab.com/postmarketOS/pmbootstrap";
