From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] bitw: add passthru.tests
Date: Fri, 14 Jul 2023 21:51:24 +0000
Message-ID: <243544.patch.96501ff13977@nixpkgs.nixlore.dev>
In-Reply-To: <243544@nixpkgs.nixlore.dev>
References: <243544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243544/commits/96501ff1397718a96693242559663df6036d080d
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/bitw/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/bitw/default.nix b/pkgs/tools/security/bitw/default.nix
index ca209182e376..5d0aa8c38c17 100644
--- a/pkgs/tools/security/bitw/default.nix
+++ b/pkgs/tools/security/bitw/default.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub, buildGoModule, lib }:
+{ fetchFromGitHub, buildGoModule, nixosTests, lib }:
 buildGoModule rec {
   pname = "bitw";
   version = "unstable-2023-04-08";
@@ -15,6 +15,7 @@ buildGoModule rec {
     sha256 = "0fglyw5gidybzyjlqi255yqrgdx1dp1a4jb5in4gfa9p87gd6nvm";
   };
 
+  passthru.tests = [ nixosTests.vaultwarden ];
   meta = with lib; {
     homepage = "https://github.com/mvdan/bitw";
     description = "Bitwarden client implementing the freedesktop secrets API";
