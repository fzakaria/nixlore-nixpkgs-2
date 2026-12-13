From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/solanum: run in nspawn
Date: Sun, 13 Dec 2026 14:46:51 +0000
Message-ID: <601883.patch.a9fa59b92a24@nixpkgs.nixlore.dev>
In-Reply-To: <601883@nixpkgs.nixlore.dev>
References: <601883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601883/commits/a9fa59b92a245333470fff39e626a96e5cfe652b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 732089aea579ee67aaab3cb9a5efcd76f7c581e8)
---
 nixos/tests/solanum.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/solanum.nix b/nixos/tests/solanum.nix
index a5f8c5f1c35a..2f9c45f1451c 100644
--- a/nixos/tests/solanum.nix
+++ b/nixos/tests/solanum.nix
@@ -12,7 +12,7 @@ in
 { pkgs, lib, ... }:
 {
   name = "solanum";
-  nodes = {
+  containers = {
     "${server}" = {
       networking.firewall.allowedTCPPorts = [ ircPort ];
       services.solanum = {
