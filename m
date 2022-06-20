From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/41] reword the comment for the `postPatch` phase
Date: Mon, 20 Jun 2022 12:25:42 +0000
Message-ID: <178320.patch.335a4f21cbcf@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/335a4f21cbcfba3eabf9674a2c116f9578ea961a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 27 ++++++++++-----------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index fdfbc0280a14..a7120fc1bed8 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -106,22 +106,21 @@ in stdenv.mkDerivation {
   ];
 
   postPatch =
-    # Fetchgit does not fetch git tags when cloning a repo, since the
-    # set of tags delivered by 'git clone' is not covered by the
-    # commit hash and will change over time as upstream adds/removes
-    # tags.  However koreader expects to find the fetched tag in the
-    # local clone; if it doesn't, it will try to fetch from the
-    # origin.  So we recreate the tag.  Before doing so we add a
-    # commit for any uncommitted changes created in the prePatch and
-    # patch phases above.
+    # Koreader expects to find the fetched tag in the local clone; if
+    # it doesn't, it will try to fetch from the origin.  Fetchgit does
+    # not fetch git tags when cloning a repo, since the set of tags
+    # delivered by 'git clone' is not covered by the commit hash and
+    # will change over time as upstream adds/removes tags.  So we must
+    # manually recreate the tag that koreader expects to find.
     #
-    # This cannot be done earlier than postPatch because the patching
-    # will change the tag's commit.
+    # Before creating the tag, we add a commit for any uncommitted
+    # changes which may have been created by the prePatch and patch
+    # phases above.  This is why the tag-creation step can happen no
+    # earlier than postPatch.
     #
-    # Note that we cannot apply patches to any of the vendored
-    # dependencies which koreader references by commit-hash -- unless
-    # we patch the commit-hash in koreader's cmake files.  Only the
-    # tag-referenced dependencies are malleable.
+    # Note: we can apply patches only to the vendored dependencies
+    # which koreader references by tag rather than by commit-hash --
+    # unless we patch the commit-hash in koreader's cmake files.
     mapAttrsToConcatStringSep "\n"
       (name: attrs: lib.optionalString (attrs?tag) ''
         git -C ${attrs.dest} config --local user.email "you@example.com"
