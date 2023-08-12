From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.13p3 -> 1.9.14p3
Date: Sat, 12 Aug 2023 15:38:08 +0000
Message-ID: <240681.c1675967931@nixpkgs.nixlore.dev>
In-Reply-To: <240681@nixpkgs.nixlore.dev>
References: <240681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240681#issuecomment-1675967931
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that baa5d1b7ff1f2a227c72343e03c5cae2f2f6f3fa `sudo: 1.9.13p3 -> 1.9.14p3` introduced this unusual regression related to stderr and newline handling:

Before (good):

```
$ { sudo printf "a\nb\nc\n" >&2; } |& nl
     1  a
     2  b
     3  c
```

After (bad):

```
$ { sudo printf "a\nb\nc\n" >&2; } |& nl
     1  a
              2 b
                      3 c
```

As if `\r` was turned to `\v`.
