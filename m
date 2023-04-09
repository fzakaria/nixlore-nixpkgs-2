From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: There's two "sad" packages, with one being not used at-all + unused nix files + perhaps even more
Date: Sun, 09 Apr 2023 20:27:23 +0000
Message-ID: <225489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225489
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There's two "sad" packages, with one being not used at-all

### Steps To Reproduce
1. Open top-level/all-packages.nix in a text-editor (as of writing https://github.com/NixOS/nixpkgs/blob/48b2f723f5/pkgs/top-level/all-packages.nix but beware this will lag, so open it locally)
2. Look at this comment:
```
  /*  This package references ghc844, which we no longer have. Unfortunately, I
      have been unable to mark it as "broken" in a way that the ofBorg bot
      recognizes. Since I don't want to merge code into master that generates
      evaluation errors, I have no other idea but to comment it out entirely.

  sad = callPackage ../applications/science/logic/sad { };
  */
```
3. Look at this
```
  sad = callPackage ../tools/text/sad { };
```
4. Wonder what happened

### Expected behavior
Should be just one

### Screenshots

### Additional context
We should just drop the old pkg's nix files after notifying the maintainer of the old package, but I'm opening this issue for discussion, because there might be more left to cleanup.

_Perhaps we should check if we have files in-tree that are no longer being referenced and do a prune of those files (and maybe check it in ci afterwards, or at least occasionally during hydra builds)._

### Notify maintainers

@fkz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225489
