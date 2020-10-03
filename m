From: "Minoru" <Minoru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.20.1 -> 2.21
Date: Sat, 03 Oct 2020 13:00:55 +0000
Message-ID: <98471.c703100014@nixpkgs.nixlore.dev>
In-Reply-To: <98471@nixpkgs.nixlore.dev>
References: <98471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98471#issuecomment-703100014
X-GitHub-Login: Minoru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Newsboat maintainer here :wave: As of recently, I also co-maintain gettext-rs and gettext-sys crates, so I guess I am responsible for these build failures no matter how you look at it :)

`GETTEXT_SYSTEM=true` won't do anything on macOS, because unlike glibc, the macOS libc doesn't contain gettext functions. So on macOS, you have two options:

1. let gettext-sys compile a copy of GNU gettext for you;
2. install GNU gettext library and point at it with `GETTEXT_DIR` or `GETTEXT_{LIB,INCLUDE,BIN}_DIR`.

Right now, option 1 takes effect (and fails). Can you please try option 2?
