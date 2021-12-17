From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcli: 1.9.7 -> 1.10.7 (wait for upstream fix)
Date: Fri, 17 Dec 2021 09:04:14 +0000
Message-ID: <147749.c996549961@nixpkgs.nixlore.dev>
In-Reply-To: <147749@nixpkgs.nixlore.dev>
References: <147749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147749#issuecomment-996549961
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, good point. Looks like it now uses `glibc`-specific API:
```
libcli.c:2521:41: error: implicit declaration of function 'strchrnul' is invalid in C99 [-Werror,-Wimplicit-function-declaration]
  if (help && !(c->help = strndup(help, strchrnul(help, '\v') - help))) {
                                        ^
```
