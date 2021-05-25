From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
Date: Tue, 25 May 2021 23:46:59 +0000
Message-ID: <124372.c848345816@nixpkgs.nixlore.dev>
In-Reply-To: <124372@nixpkgs.nixlore.dev>
References: <124372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124372#issuecomment-848345816
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the problem arises because the shebang of the ./configure script is broken?

Space after shebang is allowed:

```
$ cat hello.sh
#! /bin/sh

echo hello
```

```
$ ./hello.sh
hello
```

> git bisect points to [this commit](https://github.com/NixOS/nixpkgs/commit/99d0c004d1fdc7d74017f27e368a6f0bc1eb302e)

Are you sure? Git bisect without first parent is easily confused in repos with non-ff merges like nixpkgs and linux kernel.

The fix in #124237 looks completely unrelated.
