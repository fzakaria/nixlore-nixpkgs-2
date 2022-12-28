From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "lib/types: remove loaOf"
Date: Wed, 28 Dec 2022 23:52:30 +0000
Message-ID: <208171.patch.9af74cc7096b@nixpkgs.nixlore.dev>
In-Reply-To: <208171@nixpkgs.nixlore.dev>
References: <208171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208171/commits/9af74cc7096baa29e64edb2179604bcf494e55f3
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c8c538f2ab2432f2dd1eb637657c1bf5b54a147f.

Reason: removal did not follow a deprecation process and it hurts
        nixops 1.7 users.
---
 lib/types.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index e7e8a99e5743..270ac1748c79 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -558,6 +558,15 @@ rec {
       nestedTypes.elemType = elemType;
     };
 
+    # TODO: drop this in the future:
+    loaOf = elemType: types.attrsOf elemType // {
+      name = "loaOf";
+      deprecationMessage = "Mixing lists with attribute values is no longer"
+        + " possible; please use `types.attrsOf` instead. See"
+        + " https://github.com/NixOS/nixpkgs/issues/1800 for the motivation.";
+      nestedTypes.elemType = elemType;
+    };
+
     # Value of given type but with no merging (i.e. `uniq list`s are not concatenated).
     uniq = elemType: mkOptionType rec {
       name = "uniq";
