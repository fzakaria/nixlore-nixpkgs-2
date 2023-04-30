From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/62] nixos/tests/bazarr.nix: get rid of `with lib`
Date: Sun, 30 Apr 2023 01:24:35 +0000
Message-ID: <229030.patch.6d1287bb756d@nixpkgs.nixlore.dev>
In-Reply-To: <229030@nixpkgs.nixlore.dev>
References: <229030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229030/commits/6d1287bb756d22111e3770fbd24cb43629152759
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/bazarr.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/tests/bazarr.nix b/nixos/tests/bazarr.nix
index e59833e5e945..aa0550e243ae 100644
--- a/nixos/tests/bazarr.nix
+++ b/nixos/tests/bazarr.nix
@@ -1,13 +1,11 @@
 import ./make-test-python.nix ({ lib, ... }:
 
-with lib;
-
 let
   port = 42069;
 in
 {
   name = "bazarr";
-  meta.maintainers = with maintainers; [ d-xo ];
+  meta.maintainers = with lib.maintainers; [ d-xo ];
 
   nodes.machine =
     { pkgs, ... }:
