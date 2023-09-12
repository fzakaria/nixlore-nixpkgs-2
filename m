From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] Tell getty to use the wrapped login
Date: Tue, 12 Sep 2023 18:29:57 +0000
Message-ID: <254801.patch.23aac907516c@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/23aac907516cf8f105c4a06a61fc04ead950dbfc
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/getty.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/getty.nix b/pkgs/os-specific/bsd/freebsd/getty.nix
index 3ea43aaff9cb..2cba7dec7300 100644
--- a/pkgs/os-specific/bsd/freebsd/getty.nix
+++ b/pkgs/os-specific/bsd/freebsd/getty.nix
@@ -1,9 +1,9 @@
-{ mkDerivation, lib, stdenv, login, ... }:
+{ mkDerivation, lib, stdenv, login, useWrappedLogin ? true, ... }:
 mkDerivation {
   path = "libexec/getty";
 
   postPatch = ''
-    sed -E -i -e "s|/usr/bin/login|${login}/bin/login|g" $BSDSRCDIR/libexec/getty/*.h
+    sed -E -i -e "s|/usr/bin/login|${if useWrappedLogin then "/run/wrapped/bin/login" else "${login}/bin/login"}|g" $BSDSRCDIR/libexec/getty/*.h
   '';
 
   preBuild = lib.optionalString stdenv.cc.isClang ''
