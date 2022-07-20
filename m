From: "Sofi" <sofi+git@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ferium: add shell completions
Date: Wed, 20 Jul 2022 22:09:30 +0000
Message-ID: <182275.patch.2e86faf11a83@nixpkgs.nixlore.dev>
In-Reply-To: <182275@nixpkgs.nixlore.dev>
References: <182275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182275/commits/2e86faf11a830fa12d210d5f0591359c9253106f
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ferium/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/ferium/default.nix b/pkgs/games/ferium/default.nix
index d84b1c556153..f72ce4da7eeb 100644
--- a/pkgs/games/ferium/default.nix
+++ b/pkgs/games/ferium/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, rustPlatform, Security }:
+{ lib, stdenv, fetchFromGitHub, rustPlatform, Security, installShellFiles }:
 
 rustPlatform.buildRustPackage rec {
   pname = "ferium";
@@ -21,6 +21,15 @@ rustPlatform.buildRustPackage rec {
   # Requires an internet connection
   doCheck = false;
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    for shell in bash fish zsh; do
+      $out/bin/ferium complete $shell > ferium.$shell
+      installShellCompletion ferium.$shell
+    done
+  '';
+
   meta = with lib; {
     description = "Fast and multi-source CLI program for managing Minecraft mods and modpacks from Modrinth, CurseForge, and GitHub Releases";
     homepage = "https://github.com/gorilla-devs/ferium";
