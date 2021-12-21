From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix incorrect mktemp usage in `nix-prefetch-git` which breaks fetching LFS repositories
Date: Tue, 21 Dec 2021 09:41:05 +0000
Message-ID: <150724.c998623775@nixpkgs.nixlore.dev>
In-Reply-To: <150724@nixpkgs.nixlore.dev>
References: <150724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150724#issuecomment-998623775
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was sure I had tested it (https://github.com/NixOS/nixpkgs/pull/134122#pullrequestreview-735511568) :cry: . But now I see the error:

```
$ mktemp -d -p nix-prefetch-git-tmp-home-XXXXXXXXXX
mktemp: failed to create directory via template ‘nix-prefetch-git-tmp-home-XXXXXXXXXX/tmp.XXXXXXXXXX’: No such file or directory
```

Note that this creates the directory in $PWD, not in $TMPDIR (unlike the other mktemp calls in that script). So a follow-up or amend could be to use the same `mktemp` style as the rest of the file to not pollute $PWD (although the directory should be cleaned up after).
