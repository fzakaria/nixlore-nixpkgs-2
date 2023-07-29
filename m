From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Make condition clearer
Date: Sat, 29 Jul 2023 22:48:21 +0000
Message-ID: <245807.c1656942837@nixpkgs.nixlore.dev>
In-Reply-To: <245807@nixpkgs.nixlore.dev>
References: <245807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245807#issuecomment-1656942837
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ [ -n "${sourceRoot:-}" ] && echo hi
$ echo $?
1
$ [ -z "${sourceRoot:-}" ] || echo hi
$ echo $?
0
```

`||` hides the first command return value? But why would it fail so late in the build?

Feel free to revert
