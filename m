From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] pomerium-cli: detach from pomerium versioning
Date: Sun, 21 Aug 2022 18:07:23 +0000
Message-ID: <187775.patch.7f6ab2ddbc08@nixpkgs.nixlore.dev>
In-Reply-To: <187775@nixpkgs.nixlore.dev>
References: <187775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187775/commits/7f6ab2ddbc08de30f1e5a3b7644a5523daf51554
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pomerium-cli/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/security/pomerium-cli/default.nix b/pkgs/tools/security/pomerium-cli/default.nix
index 3731aed4e663..cded5b83643a 100644
--- a/pkgs/tools/security/pomerium-cli/default.nix
+++ b/pkgs/tools/security/pomerium-cli/default.nix
@@ -1,7 +1,6 @@
 { buildGoModule
 , fetchFromGitHub
 , lib
-, pomerium
 }:
 
 let
@@ -9,7 +8,7 @@ let
 in
 buildGoModule rec {
   pname = "pomerium-cli";
-  inherit (pomerium) version;
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "pomerium";
