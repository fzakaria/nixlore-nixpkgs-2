From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcmd: init at 0.15.3
Date: Sat, 18 Mar 2023 02:39:11 +0000
Message-ID: <221699.c1474626700@nixpkgs.nixlore.dev>
In-Reply-To: <221699@nixpkgs.nixlore.dev>
References: <221699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221699#issuecomment-1474626700
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for reporting. Building for darwin is difficult for us. On Linux it is building fine as it is. Any clue on why this is happening?

It looks like a subtle filesystem casing issue, the modules have references to both `github.com/Microsoft` and `github.com/microsoft`. On linux they end up being distinct directories but because of darwin's default-case-insensitive filesystem, both of these directories end up being merged into one.

Linux:
```
❯ exa -TL1  ./result/github.com/{M,m}icrosoft/
./result/github.com/Microsoft
└── go-winio
./result/github.com/microsoft
└── go-mssqldb
```

Darwin:
```
❯ exa -TL1  ./result/github.com/Microsoft/
./result/github.com/Microsoft
├── go-mssqldb
└── go-winio
```
