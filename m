From: "cameronfyfe" <cameron.j.fyfe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ets: use installManPage
Date: Sat, 15 Jan 2022 06:37:00 +0000
Message-ID: <155076.patch.9a9a5b408793@nixpkgs.nixlore.dev>
In-Reply-To: <155076@nixpkgs.nixlore.dev>
References: <155076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155076/commits/9a9a5b4087935b4461694cbedc40764389aeb58f
X-GitHub-Login: cameronfyfe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/tools/misc/ets/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/ets/default.nix b/pkgs/tools/misc/ets/default.nix
index 2822d00febdf..9451a5a043e2 100644
--- a/pkgs/tools/misc/ets/default.nix
+++ b/pkgs/tools/misc/ets/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
 
 buildGoModule rec {
   pname = "ets";
@@ -17,13 +17,14 @@ buildGoModule rec {
 
   ldflags = [ "-s" "-w" "-X main.version=v${version}-nixpkgs" ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
   preBuild = ''
     rm -rf fixtures
   '';
 
   postInstall = ''
-    mkdir -p $out/share/man/man1
-    cp ets.1 $out/share/man/man1
+    installManPage ets.1
   '';
 
   doCheck = false;
