From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/62] nixos/tests/jirafeau.nix: get rid of `with lib`
Date: Sun, 30 Apr 2023 01:24:46 +0000
Message-ID: <229030.patch.67fd24d50920@nixpkgs.nixlore.dev>
In-Reply-To: <229030@nixpkgs.nixlore.dev>
References: <229030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229030/commits/67fd24d50920ab63f7f54b27e016205b19a1a819
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/jirafeau.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/tests/jirafeau.nix b/nixos/tests/jirafeau.nix
index 0f5af7f718a4..dbfaf515e257 100644
--- a/nixos/tests/jirafeau.nix
+++ b/nixos/tests/jirafeau.nix
@@ -1,10 +1,8 @@
 import ./make-test-python.nix ({ lib, ... }:
 
-with lib;
-
 {
   name = "jirafeau";
-  meta.maintainers = with maintainers; [ davidtwco ];
+  meta.maintainers = with lib.maintainers; [ davidtwco ];
 
   nodes.machine = { pkgs, ... }: {
     services.jirafeau = {
