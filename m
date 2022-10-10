From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fend: install man page
Date: Mon, 10 Oct 2022 14:31:42 +0000
Message-ID: <195365.r1136121346@nixpkgs.nixlore.dev>
In-Reply-To: <195365@nixpkgs.nixlore.dev>
References: <195365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195365#pullrequestreview-1136121346
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
❯ man fend
No manual entry for fend
❯ nix shell github:rhysmdnz/nixpkgs/fend-man#fend
❯ man fend | head
fend(1)                                                                                                                                                                                                                                                                                                                                fend(1)

NAME
       fend - arbitrary-precision unit-aware calculator

SYNOPSIS
       fend [OPTION | FILE | EXPRESSION]...  [--] [EXPRESSION]...

OPTIONS
       -h, --help
```

Looks good! I see that `pandoc` is required for building the manpages from markdown, when running `documentation/build.sh`:
* https://github.com/printfn/fend/blob/a46ea97923ad15cf0e12f9547e92c0859a11b048/documentation/build.sh#L5
```sh
pandoc --standalone \
    --output=fend.1 \
    --lua-filter=include-code-files.lua \
    --lua-filter=include-files.lua \
    manpage.md
```

Reviewed-by: djanatyn <djanatyn@users.noreply.github.com>
