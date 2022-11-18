From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/sources: remove 2 usages of toString on a path which will be read using fileContents
Date: Fri, 18 Nov 2022 11:10:06 +0000
Message-ID: <199812.c1319860640@nixpkgs.nixlore.dev>
In-Reply-To: <199812@nixpkgs.nixlore.dev>
References: <199812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199812#issuecomment-1319860640
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this is related to the combination of this new function not getting exported from the file, while still getting documented.  It's actually not good to get nixpkgs docs for a function that can't be used (from outside this file), so we can either

A.  export it
```diff
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -281,2 +281,3 @@
     commitIdFromGitRepo
+    commitIdFromGitRepoOrError
 
```
B.  or not include it in the docs.  It's nice to keep description though, so e.g. this experiment worked for me:
```nix
  # Get the commit id of a git repo.
  #
  # Returns `{ value = commitHash }` or `{ error = "... message ..." }`.
  #
  # Example: commitIdFromGitRepo <nixpkgs/.git>
```
