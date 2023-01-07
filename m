From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-dotnet-module: avoid `/run/user` for downloading packages
Date: Sat, 07 Jan 2023 14:53:23 +0000
Message-ID: <209357.c1374505705@nixpkgs.nixlore.dev>
In-Reply-To: <209357@nixpkgs.nixlore.dev>
References: <209357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209357#issuecomment-1374505705
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @prusnak, any ideas how to proceed from here?

```
$ cd nixpkgs
$ rg 'export TMPDIR=/tmp' | wc -l
4
$ rg 'export TMPDIR="/tmp"' | wc -l
4
```

It seems to me that overriding TMPDIR is not that uncommon in nixpkgs.

I'd suggest to add `export TMPDIR=/tmp` just before the mktemp call and include an explanation why we want to keep this override there.
