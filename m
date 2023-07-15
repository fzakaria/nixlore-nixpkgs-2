From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openresolv: fix openresolv -R command
Date: Sat, 15 Jul 2023 17:50:52 +0000
Message-ID: <243691.patch.a6d1d0401262@nixpkgs.nixlore.dev>
In-Reply-To: <243691@nixpkgs.nixlore.dev>
References: <243691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243691/commits/a6d1d040126256208f9cebd07ce0e503cba9afed
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 which relies on sed
---
 pkgs/tools/networking/openresolv/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix              | 4 +++-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/openresolv/default.nix b/pkgs/tools/networking/openresolv/default.nix
index e937c6bcdf60..2ba9a6925b14 100644
--- a/pkgs/tools/networking/openresolv/default.nix
+++ b/pkgs/tools/networking/openresolv/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, coreutils }:
+{ lib, stdenv, fetchFromGitHub, makeWrapper, coreutils, sed }:
 
 stdenv.mkDerivation rec {
   pname = "openresolv";
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   installFlags = [ "SYSCONFDIR=$(out)/etc" ];
 
   postInstall = ''
-    wrapProgram "$out/sbin/resolvconf" --set PATH "${coreutils}/bin"
+    wrapProgram "$out/sbin/resolvconf" --set PATH "${lib.makeBinPath [ coreutils sed ]}"
   '';
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b4cc4c4ae9bc..be6a4660bdb8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11145,7 +11145,9 @@ with pkgs;
 
   openobex = callPackage ../tools/bluetooth/openobex { };
 
-  openresolv = callPackage ../tools/networking/openresolv { };
+  openresolv = callPackage ../tools/networking/openresolv {
+    sed = gnused;
+  };
 
   openrgb = libsForQt5.callPackage ../applications/misc/openrgb { };
 
