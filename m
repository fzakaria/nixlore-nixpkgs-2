From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lib/types: Remove types.list, it's been deprecated long enough
Date: Fri, 04 Sep 2020 12:11:54 +0000
Message-ID: <97114.patch.14095f8f480d@nixpkgs.nixlore.dev>
In-Reply-To: <97114@nixpkgs.nixlore.dev>
References: <97114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97114/commits/14095f8f480d850d146341abb72bb81d9952248c
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been deprecated since fd803fce606a007403ba6d05f09ed2e6a3371830
(2013-08-22)
---
 lib/types.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index f999805e1a98..caeb688fd908 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -255,9 +255,6 @@ rec {
       merge = mergeEqualOption;
     };
 
-    # TODO: drop this in the future:
-    list = builtins.trace "`types.list` has been removed; please use `types.listOf` instead" types.listOf;
-
     listOf = elemType: mkOptionType rec {
       name = "listOf";
       description = "list of ${elemType.description}s";
