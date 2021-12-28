From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: enable failglob
Date: Tue, 28 Dec 2021 15:29:05 +0000
Message-ID: <142860.c1002159153@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860#issuecomment-1002159153
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like `nullglob` is the correct one, and what bash is missing is a distinction like `*` vs `+` in (extended posix) regexes.
> 
> I wonder if we could upstream such a thing in to bash?
> 

While I completely agree that this is the only natural (even in formal sense of the word) choice, the bash "ecosystem" is not very friendly to the category theory point of view. For example
```sh
cp -t directory/
```
will error instead of just not copying anything.
So a glob as in `cp -t directory/ foo*` that doesn't match anything will still cause the whole command to fail unfortunately.
