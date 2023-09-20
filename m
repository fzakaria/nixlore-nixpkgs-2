From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntb: init at 1.4.6
Date: Wed, 20 Sep 2023 08:18:36 +0000
Message-ID: <255854.c1727208281@nixpkgs.nixlore.dev>
In-Reply-To: <255854@nixpkgs.nixlore.dev>
References: <255854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255854#issuecomment-1727208281
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked what was going on `#nix:nixos.org` and @alyssais suggested that it could be that darwin cannot distinguish between files with the same name modulo case.

Indeed running `find . | perl -ne 's!([^/]+)$!lc $1!e; print if 1 == $seen{$_}++'` I found out these two files:

```
./openapi/docs/AddOnResponse.md
./openapi/docs/AddonResponse.md
```

I don't know what happens when these files are fetched on darwin, probably one of them is overwritten. Anyway, since they are documentation it shouldn't be a problem.
