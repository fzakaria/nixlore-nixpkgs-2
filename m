From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-wrapper: prevent duplicate path entries
Date: Sat, 07 Aug 2021 17:02:46 +0000
Message-ID: <104665.c894679335@nixpkgs.nixlore.dev>
In-Reply-To: <104665@nixpkgs.nixlore.dev>
References: <104665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104665#issuecomment-894679335
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: https://github.com/NixOS/rfcs/pull/75

> > If I parse this correctly, this will make `--prefix` no-op too, when the value is already in the variable.
> 
> Yes that's correct.

Perhaps what should happen when `--prefix` is used with an env var value already present in the wrapper, is to move that value to the beginning, and delete the presence of it from the remaining value. For example if without `--prefix` the env var would be:

```
PATH="path1:path2:my-path"
```

With `--prefix PATH my-path` it would come out as:

```
PATH="my-path:path1:path2"
```
