From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] change various expressions to use pname and version
Date: Thu, 01 Jul 2021 04:08:09 +0000
Message-ID: <128843.c871899643@nixpkgs.nixlore.dev>
In-Reply-To: <128843@nixpkgs.nixlore.dev>
References: <128843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128843#issuecomment-871899643
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there seems to be no reason for mercurial_4 to have the src like this

```
, mercurialSrc ? fetchurl rec {
    meta.name = "mercurial-${meta.version}";
    meta.version = "4.9.1";
    url = "https://mercurial-scm.org/release/${meta.name}.tar.gz";
    sha256 = "0iybbkd9add066729zg01kwz5hhc1s6lhp9rrnsmzq6ihyxj3p8v";
  }
```
building it fails anyways 
```
nix-build '.' -A mercurial_4
error: certifi-2021.05.30 not supported for interpreter python2.7
(use '--show-trace' to show detailed location information)
```

will fixup `switch mercurial_4 and tortoisehg to pname` in to the other commit after someone has reviewed it
