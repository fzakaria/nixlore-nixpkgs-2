From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/solanum: run in nspawn
Date: Sun, 13 Dec 2026 14:33:28 +0000
Message-ID: <601880.patch.732089aea579@nixpkgs.nixlore.dev>
In-Reply-To: <601880@nixpkgs.nixlore.dev>
References: <601880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601880/commits/732089aea579ee67aaab3cb9a5efcd76f7c581e8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
