From: "exarkun" <exarkun@twistedmatrix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxHeaders: Remove the Python 2 dependency
Date: Thu, 09 Feb 2023 00:39:06 +0000
Message-ID: <215412.patch.87a20d45bdef@nixpkgs.nixlore.dev>
In-Reply-To: <215412@nixpkgs.nixlore.dev>
References: <215412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215412/commits/87a20d45bdef97e1d0acda2401ff5a4ccbd156d0
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 2 is end-of-life and no longer evaluates and
the build process does not appear to actually require
Python.
---
 pkgs/os-specific/linux/kernel-headers/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
index 34fbde9d676a..f1e06007f51a 100644
--- a/pkgs/os-specific/linux/kernel-headers/default.nix
+++ b/pkgs/os-specific/linux/kernel-headers/default.nix
@@ -1,10 +1,10 @@
 { stdenvNoCC, lib, buildPackages, fetchurl, perl, elf-header
-, bison ? null, flex ? null, python ? null, rsync ? null
+, bison ? null, flex ? null, rsync ? null
 , writeTextFile
 }:
 
 assert stdenvNoCC.hostPlatform.isAndroid ->
-  (flex != null && bison != null && python != null && rsync != null);
+  (flex != null && bison != null && rsync != null);
 
 let
 
@@ -50,7 +50,7 @@ let
     nativeBuildInputs = [
       perl elf-header
     ] ++ lib.optionals stdenvNoCC.hostPlatform.isAndroid [
-      flex bison python rsync
+      flex bison rsync
     ] ++ lib.optionals (stdenvNoCC.buildPlatform.isDarwin &&
                         stdenvNoCC.hostPlatform.isMips) [
       darwin-endian-h
