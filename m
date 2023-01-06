From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libva: don't auto update
Date: Fri, 06 Jan 2023 16:04:06 +0000
Message-ID: <209328.patch.df130fc10864@nixpkgs.nixlore.dev>
In-Reply-To: <209328@nixpkgs.nixlore.dev>
References: <209328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209328/commits/df130fc10864c0acb0597ae3607eea9f4b7df357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this package is stuck in time
---
 pkgs/development/libraries/libva/1.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libva/1.nix b/pkgs/development/libraries/libva/1.nix
index b3ad61d4b283..63be647f015a 100644
--- a/pkgs/development/libraries/libva/1.nix
+++ b/pkgs/development/libraries/libva/1.nix
@@ -18,6 +18,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libva" + lib.optionalString minimal "-minimal";
+  # nixpkgs-update: no auto update
   version = "1.8.3";
 
   src = fetchFromGitHub {
