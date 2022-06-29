From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] colima: add version test
Date: Wed, 29 Jun 2022 06:23:16 +0000
Message-ID: <179522.patch.0e4856e905a1@nixpkgs.nixlore.dev>
In-Reply-To: <179522@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522/commits/0e4856e905a1a575e8df3837fe92daa28a72d834
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/colima/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
index 7f4fd63dcfab..16423ac98db5 100644
--- a/pkgs/applications/virtualization/colima/default.nix
+++ b/pkgs/applications/virtualization/colima/default.nix
@@ -5,6 +5,9 @@
 , lima
 , makeWrapper
 , qemu
+, testers
+, colima
+, runCommand
 }:
 
 buildGoModule rec {
@@ -47,6 +50,11 @@ buildGoModule rec {
       --zsh <($out/bin/colima completion zsh)
   '';
 
+  passthru.tests.version = testers.testVersion {
+    package = colima;
+    command = "HOME=$(mktemp -d) colima version";
+  };
+
   meta = with lib; {
     description = "Container runtimes on MacOS (and Linux) with minimal setup";
     homepage = "https://github.com/abiosoft/colima";
