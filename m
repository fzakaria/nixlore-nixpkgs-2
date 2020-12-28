From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Mon, 28 Dec 2020 00:02:07 +0000
Message-ID: <107768.c751531617@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-751531617
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced here as well.

There are two different issues.

1) The zip contains weird directory names, which are probably not allowed on APFS:

```
test/fixtures/_filedir/a$b
test/fixtures/_filedir/a&b
test/fixtures/_filedir/a'b
test/fixtures/_get_cword/ääää§
...
```

2) It also contains filenames which collide when the case is ignored (so it asks for rename when unpacked onto a case-insensitive FS):

```
test/fixtures/.DVI.BZ2
test/fixtures/.DVI.bz2
test/fixtures/.DVI.GZ
test/fixtures/.DVI.gz
...
```
