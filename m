From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] iosevka-comfy: Switch from fetchFromSourcehut to fetchFromGitHub
Date: Wed, 04 Oct 2023 19:53:24 +0000
Message-ID: <259054.patch.334fa9355f2a@nixpkgs.nixlore.dev>
In-Reply-To: <259054@nixpkgs.nixlore.dev>
References: <259054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259054/commits/334fa9355f2a88d8cb5157bb6bc405d3bfc8a6ca
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The former sends .tar.gz files that tar has trouble uncompressing.
---
 pkgs/data/fonts/iosevka/comfy.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/iosevka/comfy.nix b/pkgs/data/fonts/iosevka/comfy.nix
index 216493a9df8b..04fe020f861a 100644
--- a/pkgs/data/fonts/iosevka/comfy.nix
+++ b/pkgs/data/fonts/iosevka/comfy.nix
@@ -1,4 +1,4 @@
-{ lib, iosevka, fetchFromSourcehut, fetchFromGitHub, buildNpmPackage }:
+{ lib, iosevka, fetchFromGitHub, buildNpmPackage }:
 
 let
   sets = [
@@ -21,8 +21,8 @@ let
     "comfy-wide-motion-duo"   # Slab   | Wide    | Duospaced  | Yes       |
   ];
   version = "1.4.0";
-  src = fetchFromSourcehut {
-    owner = "~protesilaos";
+  src = fetchFromGitHub {
+    owner = "protesilaos";
     repo = "iosevka-comfy";
     rev = version;
     sha256 = "sha256-kfEEJ6F1/dsG9CSLWcr0QOOnQxHPgPgb4QhgFrHTklE=";
