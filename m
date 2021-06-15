From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/testing: mark test attr sets for recursion by tools
Date: Tue, 15 Jun 2021 15:02:30 +0000
Message-ID: <126957.patch.56238f1d138c@nixpkgs.nixlore.dev>
In-Reply-To: <126957@nixpkgs.nixlore.dev>
References: <126957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126957/commits/56238f1d138c59d48be9f07456fe3d208b5bf9f3
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intended to teach ofborg to happily evaluate
`@ofborg test installers` as _all_ tests under the installer node
---
 nixos/tests/all-tests.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d8fcbde6bc0c..5b672a039941 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -13,7 +13,7 @@ let
   discoverTests = val:
     if !isAttrs val then val
     else if hasAttr "test" val then callTest val
-    else mapAttrs (n: s: discoverTests s) val;
+    else recurseIntoAttrs (mapAttrs (n: s: discoverTests s) val);
   handleTest = path: args:
     discoverTests (import path ({ inherit system pkgs; } // args));
   handleTestOn = systems: path: args:
