From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zsh for armv7l (cross-compiled)
Date: Wed, 24 May 2023 13:06:40 +0000
Message-ID: <233805.c1561114337@nixpkgs.nixlore.dev>
In-Reply-To: <233805@nixpkgs.nixlore.dev>
References: <233805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233805#issuecomment-1561114337
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely something related to glibc, since building with musl (at least through pkgsStatic) works. Also since it can't find any of these during configure:

```
(...)
checking for timelocal... no
checking for difftime... no
checking for gettimeofday... no
checking for clock_gettime... no
checking for select... no
(...)
```
