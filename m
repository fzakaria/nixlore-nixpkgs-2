From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lib/types.nix: listOf.check needs to check the elements
Date: Thu, 19 May 2022 03:21:35 +0000
Message-ID: <173568.patch.f886d6e9e8cd@nixpkgs.nixlore.dev>
In-Reply-To: <173568@nixpkgs.nixlore.dev>
References: <173568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173568/commits/f886d6e9e8cd1e7ad07089a8a80f1fe027c5392d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this commit, the `check` method in the `listOf` type in
`lib/types.nix` would accept *any* list, even if the list was not in
fact a "list of" the specified type.  This meant that for checking
purposes, `listOf bool` and `listOf int` were the same thing.

This commit fixes that problem.
---
 lib/types.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 2590d3e8710b..7cce5178b451 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -397,8 +397,8 @@ rec {
 
     listOf = elemType: mkOptionType rec {
       name = "listOf";
-      description = "list of ${elemType.description}";
-      check = isList;
+      description = "list of ${elemType.description}s";
+      check = v: isList v && all (elemType.check) v;
       merge = loc: defs:
         map (x: x.value) (filter (x: x ? value) (concatLists (imap1 (n: def:
           imap1 (m: def':
