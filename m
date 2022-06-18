From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc's include order differs between glibc and musl
Date: Sat, 18 Jun 2022 20:05:09 +0000
Message-ID: <142066.c1159551896@nixpkgs.nixlore.dev>
In-Reply-To: <142066@nixpkgs.nixlore.dev>
References: <142066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142066#issuecomment-1159551896
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU `cc1` is being called with equivalent options in both `musl` and `glibc` cases. That means `cc1` driver itself takes different include order. I think all the musl-specific overrides come from here:

https://gcc.gnu.org/git/?p=gcc.git;a=blob;f=gcc/config/linux.h;h=74f70793d90d5f4ff82bbddc0fac6360280b93c1;hb=HEAD#l135
