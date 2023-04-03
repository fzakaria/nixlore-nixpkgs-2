From: "Geraint Ballinger" <G3zz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Update doc/builders/special/darwin-builder.section.md
Date: Mon, 03 Apr 2023 14:05:44 +0000
Message-ID: <224480.patch.bcbe73add57e@nixpkgs.nixlore.dev>
In-Reply-To: <224480@nixpkgs.nixlore.dev>
References: <224480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224480/commits/bcbe73add57ef7f56a00d67a7bddc9926e8abf31
X-GitHub-Login: G3zz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gabriella Gonzalez <GenuineGabriella@gmail.com>
---
 doc/builders/special/darwin-builder.section.md | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
index abeb349e0f14..942d23427379 100644
--- a/doc/builders/special/darwin-builder.section.md
+++ b/doc/builders/special/darwin-builder.section.md
@@ -81,14 +81,12 @@ $ sudo launchctl kickstart -k system/org.nixos.nix-daemon
     pkgs = nixpkgs.legacyPackages."${system}";
     linuxSystem = builtins.replaceStrings [ "darwin" ] [ "linux" ] system;
 
-    darwin-builder = import "${nixpkgs}/nixos" {
+    darwin-builder = nixpkgs.nixosSystem {
       system = linuxSystem;
-      configuration = {
-        imports = [
-          "${nixpkgs}/nixos/modules/profiles/macos-builder.nix"
-        ];
-        virtualisation.host.pkgs = pkgs;
-      };
+      modules = [
+        "${nixpkgs}/nixos/modules/profiles/macos-builder.nix"
+        { virtualisation.host.pkgs = pkgs; }
+      ];
     };
   in {
 
