From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/tests/deepin.nix: remove overuses of `with`
Date: Sat, 29 Jul 2023 01:30:32 +0000
Message-ID: <245981.patch.38abac97f2b7@nixpkgs.nixlore.dev>
In-Reply-To: <245981@nixpkgs.nixlore.dev>
References: <245981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245981/commits/38abac97f2b750d7eca0a1274acab8e2b477207a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/deepin.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/tests/deepin.nix b/nixos/tests/deepin.nix
index acec27ca1c42..7b2e2430f31c 100644
--- a/nixos/tests/deepin.nix
+++ b/nixos/tests/deepin.nix
@@ -1,9 +1,7 @@
 import ./make-test-python.nix ({ pkgs, lib, ... }: {
   name = "deepin";
 
-  meta = with lib; {
-    maintainers = teams.deepin.members;
-  };
+  meta.maintainers = lib.teams.deepin.members;
 
   nodes.machine = { ... }: {
     imports = [
