From: "Geraint Ballinger" <G3zz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Update doc/builders/special/darwin-builder.section.md
Date: Mon, 03 Apr 2023 14:05:43 +0000
Message-ID: <224480.patch.17fe56c501d7@nixpkgs.nixlore.dev>
In-Reply-To: <224480@nixpkgs.nixlore.dev>
References: <224480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224480/commits/17fe56c501d7f41a4e2b01c140bab0d3de42284e
X-GitHub-Login: G3zz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gabriella Gonzalez <GenuineGabriella@gmail.com>
---
 doc/builders/special/darwin-builder.section.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
index 1d0921d0ad30..abeb349e0f14 100644
--- a/doc/builders/special/darwin-builder.section.md
+++ b/doc/builders/special/darwin-builder.section.md
@@ -77,8 +77,8 @@ $ sudo launchctl kickstart -k system/org.nixos.nix-daemon
   let
 
     inherit (darwin.lib) darwinSystem;
-    pkgs = nixpkgs.legacyPackages.aarch64-darwin;
-    system = pkgs.stdenv.hostPlatform.system;
+    system = "aarch64-darwin";
+    pkgs = nixpkgs.legacyPackages."${system}";
     linuxSystem = builtins.replaceStrings [ "darwin" ] [ "linux" ] system;
 
     darwin-builder = import "${nixpkgs}/nixos" {
