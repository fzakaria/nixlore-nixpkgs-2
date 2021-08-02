From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] lib/modules: Default to emptyValue of types if no definitions
Date: Mon, 02 Aug 2021 20:15:12 +0000
Message-ID: <132448.patch.102d57d5c524@nixpkgs.nixlore.dev>
In-Reply-To: <132448@nixpkgs.nixlore.dev>
References: <132448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132448/commits/102d57d5c524e56b352d50049e3d9caabd48933b
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch makes it so that if an option has no definitions, but its
type specifies an `emptyValue`, that is used instead of throwing an error.

This means that for e.g. `attrsOf`, there's no need to specify a default
of `default = {}` anymore. Other types that have such a default are
`nullOr` (default `null`), `submodule` (default `{}`) and `listOf`
(default `[]`).
---
 lib/modules.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/modules.nix b/lib/modules.nix
index e3bb27aa9462..1bc35df91df8 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -646,6 +646,8 @@ rec {
         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
         else let allInvalid = filter (def: ! type.check def.value) defsFinal;
         in throw "A definition for option `${showOption loc}' is not of type `${type.description}'. Definition values:${showDefs allInvalid}"
+      else if type.emptyValue ? value then
+        type.emptyValue.value
       else
         # (nixos-option detects this specific error message and gives it special
         # handling.  If changed here, please change it there too.)
