From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] nixos/pam: entries: replace orderOf with builtins.sort
Date: Sun, 29 Nov 2020 05:06:14 +0000
Message-ID: <105319.patch.e36c614688f9@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/e36c614688f96ec824c22abc50326b849e8f3a8f
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 nixos/modules/security/pam/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/security/pam/default.nix b/nixos/modules/security/pam/default.nix
index 5b772893bdde..93a979977248 100644
--- a/nixos/modules/security/pam/default.nix
+++ b/nixos/modules/security/pam/default.nix
@@ -64,18 +64,13 @@ let
     };
   };
 
-  entriesType = entryType: types.orderOf {
-    before = a: b: a.value.order < b.value.order;
-    elemType = with types; (submodule (pamEntryModule entryType));
-  };
-
   mkEntriesOption = entryType: mkOption {
-    type = entriesType entryType;
+    type = with types; attrsOf (submodule (pamEntryModule entryType));
     default = {};
     description = ''
       The ${entryType}-type entries of this service.
     '';
-
+    apply = value: builtins.sort (lhs: rhs: lhs.order < rhs.order) (attrValues value);
   };
 
   pamServiceModule = { config, ... }: {
