From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lighthouse: module add defaults
Date: Mon, 07 Nov 2022 14:02:21 +0000
Message-ID: <200025.patch.439f2c0d93e5@nixpkgs.nixlore.dev>
In-Reply-To: <200025@nixpkgs.nixlore.dev>
References: <200025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200025/commits/439f2c0d93e5b503d450ae21aee14a5484862921
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/blockchain/ethereum/lighthouse.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/blockchain/ethereum/lighthouse.nix b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
index 57e32132f1d1..6002b16785a7 100644
--- a/nixos/modules/services/blockchain/ethereum/lighthouse.nix
+++ b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
@@ -10,6 +10,7 @@ in {
     services.lighthouse = {
       beacon = mkOption {
         description = lib.mdDoc "Beacon node";
+        default = {};
         type = types.submodule {
           options = {
             enable = lib.mkEnableOption (lib.mdDoc "Lightouse Beacon node");
@@ -143,6 +144,7 @@ in {
 
       validator = mkOption {
         description = lib.mdDoc "Validator node";
+        default = {};
         type = types.submodule {
           options = {
             enable = mkOption {
