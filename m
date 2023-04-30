From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/62] nixos/tests/uptime-kuma.nix: get rid of `with lib`
Date: Sun, 30 Apr 2023 01:25:08 +0000
Message-ID: <229030.patch.9fe5926b1553@nixpkgs.nixlore.dev>
In-Reply-To: <229030@nixpkgs.nixlore.dev>
References: <229030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229030/commits/9fe5926b1553272ed34a5ed99aa141870ab6d960
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/uptime-kuma.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/tests/uptime-kuma.nix b/nixos/tests/uptime-kuma.nix
index 3d588d73cdb5..00e2008a5257 100644
--- a/nixos/tests/uptime-kuma.nix
+++ b/nixos/tests/uptime-kuma.nix
@@ -1,10 +1,8 @@
 import ./make-test-python.nix ({ lib, ... }:
 
-with lib;
-
 {
   name = "uptime-kuma";
-  meta.maintainers = with maintainers; [ julienmalka ];
+  meta.maintainers = with lib.maintainers; [ julienmalka ];
 
   nodes.machine =
     { pkgs, ... }:
