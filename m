From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: don't fetch everything when given a hash
Date: Wed, 06 Jul 2022 23:33:02 +0000
Message-ID: <130040.c1176855928@nixpkgs.nixlore.dev>
In-Reply-To: <130040@nixpkgs.nixlore.dev>
References: <130040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130040#issuecomment-1176855928
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should maybe have updated the comment in `fetchgit/default.nix`, because it still claims that git does not support fetching revisions.

Maybe something like:
```diff
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -32,17 +32,20 @@ in
 }:
 
 /* NOTE:
-   fetchgit has one problem: git fetch only works for refs.
-   This is because fetching arbitrary (maybe dangling) commits may be a security risk
-   and checking whether a commit belongs to a ref is expensive. This may
-   change in the future when some caching is added to git (?)
+   fetchgit had one problem: git fetch only worked for refs.
+   This was because fetching arbitrary (maybe dangling) commits might have been a security risk
+   and checking whether a commit belongs to a ref was expensive. This changed in 2015
+   with the release of git 2.5.0 https://github.com/git/git/blob/master/Documentation/RelNotes/2.5.0.txt#L106
    Usually refs are either tags (refs/tags/*) or branches (refs/heads/*)
    Cloning branches will make the hash check fail when there is an update.
    But not all patches we want can be accessed by tags.
 
-   The workaround is getting the last n commits so that it's likely that they
+   The workaround was getting the last n commits so that it it's likely that they
    still contain the hash we want.
 
+   As the new behaviour is optional, we try the new one, but fall back.
+   This change was introduced in 11df41199ba8a1497d8530dbf478ef10147a93bb.
+
    for now : increase depth iteratively (TODO)
 
    real fix: ask git folks to add a
