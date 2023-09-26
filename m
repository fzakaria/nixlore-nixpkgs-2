From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset`: Representation for empty file sets without a base path
Date: Tue, 26 Sep 2023 01:51:54 +0000
Message-ID: <257351.c1734707654@nixpkgs.nixlore.dev>
In-Reply-To: <257351@nixpkgs.nixlore.dev>
References: <257351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257351#issuecomment-1734707654
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just from looking at it, it's not evident what the base path _should_ be, and intuitively I'd say it's their common prefix. If you want it to be the longest path in the resulting set, it should be documented very visibly.

The base path is mostly an invisible implementation detail, users shouldn't have to know about it. The only interaction of it with the user is in this error message:

```
nix-repl> fileset.toSource { root = ./foo; fileset = ./.; }
error: lib.fileset.toSource: `fileset` could contain files in /home/user/src,
  which is not under the `root` (/home/user/src/foo). Potential solutions:
   - Set `root` to /home/user/src or any directory higher up.
     This changes the layout of the resulting store path.
   - Set `fileset` to a file set that cannot contain files outside the `root` (/home/user/src/foo).
     This could change the files included in the result.
```

This error should only be thrown when it's relevant, meaning when there could be some file outside the `root` in the `fileset`.

`intersect ./foo ./.` can never contain files outside `./foo`, so it should not thrown this error. Similarly, `intersect ./foo ./bar` can never contain any files at all, so it should not throw that error either.

> Maybe even guard it by an invariant that the base path is never shortened in operations?

Comparatively, `union` needs the common prefix path as the base path, it's a kind of duality! `union ./foo ./bar` can contain files from either, so the base path should be `./.`.
